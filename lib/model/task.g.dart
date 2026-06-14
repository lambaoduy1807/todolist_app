// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'task.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class TaskAdapter extends TypeAdapter<Task> {
  @override
  final int typeId = 0;

  @override
  Task read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Task(
      id: fields[0] as int,
      title: fields[1] as String,
      dateStart: fields[2] as DateTime,
      dateEnd: fields[3] as DateTime,
      priority: fields[4] as String,
      hasReminder: fields[5] as bool,
      isCompleted: fields[6] as bool,
      isRepeat: fields[8] as bool,
      isPastDue: fields[7] as bool,
      note: fields[9] == null ? '' : fields[9] as String,
      completedDates:
          fields[10] == null ? [] : (fields[10] as List).cast<DateTime>(),
    );
  }

  @override
  void write(BinaryWriter writer, Task obj) {
    writer
      ..writeByte(11)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.title)
      ..writeByte(9)
      ..write(obj.note)
      ..writeByte(2)
      ..write(obj.dateStart)
      ..writeByte(3)
      ..write(obj.dateEnd)
      ..writeByte(4)
      ..write(obj.priority)
      ..writeByte(5)
      ..write(obj.hasReminder)
      ..writeByte(6)
      ..write(obj.isCompleted)
      ..writeByte(7)
      ..write(obj.isPastDue)
      ..writeByte(8)
      ..write(obj.isRepeat)
      ..writeByte(10)
      ..write(obj.completedDates);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is TaskAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
