part of '../../../main.dart';

extension _SavingsShowgoal on _WispenHomeState {
  Future<void> showGoal() async {
    final name = TextEditingController(), target = TextEditingController();
    final notes = TextEditingController();
    final form = GlobalKey<FormState>();
    DateTime? targetDate;
    String priority = 'Normal';
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (ctx) => Padding(
        padding: EdgeInsets.fromLTRB(
          20,
          24,
          20,
          MediaQuery.of(ctx).viewInsets.bottom + 20,
        ),
        child: Form(
          key: form,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Create savings goal',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800),
              ),
              SizedBox(height: 15),
              TextFormField(
                controller: name,
                decoration: InputDecoration(labelText: 'Goal name'),
                validator: (v) =>
                    v == null || v.trim().isEmpty ? 'Enter a name' : null,
              ),
              SizedBox(height: 10),
              TextFormField(
                controller: target,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                decoration: InputDecoration(
                  labelText: 'Target amount',
                  suffixText: currency,
                ),
                validator: (v) =>
                    v == null ||
                        parseMinorUnits(v, currency) == null ||
                        parseMinorUnits(v, currency)! <= 0
                    ? 'Enter a target'
                    : null,
              ),
              SizedBox(height: 10),
              StatefulBuilder(
                builder: (ctx, refresh) => Column(
                  children: [
                    DropdownButtonFormField<String>(
                      initialValue: priority,
                      decoration: InputDecoration(labelText: 'Priority'),
                      items: const ['Low', 'Normal', 'High']
                          .map(
                            (v) => DropdownMenuItem(value: v, child: Text(v)),
                          )
                          .toList(),
                      onChanged: (value) =>
                          refresh(() => priority = value ?? priority),
                    ),
                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text('Target date'),
                      subtitle: Text(
                        targetDate == null
                            ? 'Choose a date'
                            : DateFormat('d MMM yyyy').format(targetDate!),
                      ),
                      trailing: Icon(Icons.calendar_month_outlined),
                      onTap: () async {
                        final picked = await showDatePicker(
                          context: ctx,
                          initialDate: DateTime.now().add(
                            const Duration(days: 30),
                          ),
                          firstDate: DateTime.now(),
                          lastDate: DateTime(2100),
                        );
                        if (picked != null) refresh(() => targetDate = picked);
                      },
                    ),
                  ],
                ),
              ),
              TextField(
                controller: notes,
                maxLines: 2,
                decoration: InputDecoration(labelText: 'Notes (optional)'),
              ),
              SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: () async {
                    if (!form.currentState!.validate()) return;
                    if (targetDate == null) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Choose a target date.')),
                      );
                      return;
                    }
                    await db
                        .into(db.financeGoals)
                        .insert(
                          FinanceGoalsCompanion.insert(
                            id: DateTime.now().microsecondsSinceEpoch
                                .toString(),
                            name: name.text.trim(),
                            targetMinor: parseMinorUnits(
                              target.text,
                              currency,
                            )!,
                            currency: Value(currency),
                            targetDate: Value(targetDate),
                            priority: Value(priority),
                            notes: Value(
                              notes.text.trim().isEmpty
                                  ? null
                                  : notes.text.trim(),
                            ),
                          ),
                        );
                    if (ctx.mounted) Navigator.pop(ctx);
                  },
                  style: FilledButton.styleFrom(backgroundColor: forest),
                  child: Text('Create goal'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
    name.dispose();
    target.dispose();
    notes.dispose();
  }
}
