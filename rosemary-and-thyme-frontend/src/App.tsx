import { Title } from '@solidjs/meta';
import { Loading } from 'solid-js';
// Typed client env, validated and baked in at build time (see env.ts).
import { env } from 'virtual:solid-env/client';
import NotificationProvider from './pages/shared/notification-context/notificationContext';
import { Router } from './router';
import './app.css';

export default function App() {
  return (
    <Router>
      {(props) => (
        <NotificationProvider>
          <Title>{env.VITE_APP_NAME}</Title>
          <Loading fallback={<main>Loading…</main>}>{props.children}</Loading>
        </NotificationProvider>
      )}
    </Router>
  );
}
