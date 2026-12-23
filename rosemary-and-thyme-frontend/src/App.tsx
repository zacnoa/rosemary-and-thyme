import { Title } from '@solidjs/meta';
import { Loading } from 'solid-js';
// Typed client env, validated and baked in at build time (see env.ts).
import { env } from 'virtual:solid-env/client';
import CreateRecipeProvider from './pages/recipe-page/createRecipeContext';
import AppLoading from './pages/shared/appLoading';
import NotificationProvider from './pages/shared/notification-context/notificationContext';
import { Router } from './router';
import './app.css';

export default function App() {
  return (
    <Router>
      {(props) => (
        <NotificationProvider>
          <Title>{env.VITE_APP_NAME}</Title>
          <CreateRecipeProvider>
            <Loading fallback={<AppLoading />}>{props.children}</Loading>
          </CreateRecipeProvider>
        </NotificationProvider>
      )}
    </Router>
  );
}
