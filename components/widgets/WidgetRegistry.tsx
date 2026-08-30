import React from 'react';
import GreetingWidget from './GreetingWidget';
import TaskListWidget from './TaskListWidget';
import ReminderListWidget from './ReminderListWidget';
import CardWidget from './CardWidget';

export type WidgetType = 'greeting' | 'taskList' | 'reminderList' | 'card';

export type WidgetProps = {
  [key: string]: any;
};

export type WidgetDefinition = {
  type: WidgetType;
  props: WidgetProps;
};

export const widgetRegistry: Record<WidgetType, React.ComponentType<any>> = {
  greeting: GreetingWidget,
  taskList: TaskListWidget,
  reminderList: ReminderListWidget,
  card: CardWidget,
};

export function getWidgetComponent(type: WidgetType): React.ComponentType<any> | null {
  return widgetRegistry[type] || null;
}


