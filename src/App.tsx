import { Suspense } from 'react';
import { ErrorBoundary } from 'react-error-boundary';
import './App.css';
import TodoList from './components/TodoList';
import TodoManagement from './components/TodoManagement';
import TodoCreationForm from './components/TodoCreationForm';
import { ErrorPopUp } from './components/ErrorMessage';
import { useAppStore } from './useStore';
import { DEBUG } from './debug';

export default function App() {
  const errorMessage = useAppStore((state) => state.errorMessage);
  const clearError = useAppStore((state) => state.clearError);

  return (
    <ErrorBoundary fallback={<p>⚠️Something went wrong</p>}>
      <Suspense fallback={<div>Loading...</div>}>
        {DEBUG && (
          <div className="env-banner">DEV MODE — debug ON</div>
        )}
        <div className="site-body">
          <h1>Web Todo</h1>
          {errorMessage && (
            <ErrorPopUp message={errorMessage} onClose={clearError} />
          )}
          <TodoCreationForm />
          <TodoManagement />
          <TodoList />
        </div>
      </Suspense>
    </ErrorBoundary>
  );
}
