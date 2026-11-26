Import  React, { useState, useEffect } from 'react';   
import {
  CreditCard,
  BookOpen,
  Store,
  User,
  LogOut,
  CheckCircle2,
  AlertCircle,
  Menu,
  X,
  Settings,
  Users,
  Loader2,
  ShieldCheck,
  Phone,
  QrCode,
  Lock,
  Mail,
  ArrowRight
} from 'lucide-react';

const COURSES = [
  { id: 1, title: 'Bartender para mujeres junto a HOLBOX', date: 'Sep 2026', spots: 20, description: 'Aprende el arte de la combinacion de bebidas, esp, gastronomía.' },
  { id: 2, title: 'Mantenimiento AA y reparación de refrigeracion', date: ' Sep 2026', spots: 15, description: 'Teorico practico en reparacion de aires acondicionados y heladeras domesticas.' },
  { id: 3, title: '2da edición Manejo de Drones Agro', date: 'Sep 2026', spots: 30, description: 'Op. de Drones Agropecuarios,manejo de naves no tripuladas.' },
  { id: 4, title: 'Mantenimiento de piletas', date: 'Oct 2026', spots: 25, description: 'Tecnicas en mantenimiento e higuiene.' },
 { id: 5, title: 'Manejo de autoelevadores ', date: 'Oct 2026', spots: 25, description: 'Op. de veiculos especiales, .' },
 { id: 6, title: 'Peluqueria canina', date: 'Oct 2026', spots: 15, description: 'Especializacion en cuidado, higuiene y estetica canina.' },
];

const BUSINESSES = [
  { id: 1, name: 'Ferretería Industrial San Francisco', discount: '15% de descuento en herramientas y materiales', category: 'Ferretería' },
  { id: 2, name: 'Corralón de Materiales El Trébol', discount: '10% en áridos y revestimientos', category: 'Construcción' },
  { id: 3, name: 'Pinturerías del Centro', discount: '20% en pinturas y accesorios', category: 'Pinturería' },
  { id: 4, name: 'Hogar y Confort Amoblamientos', discount: '15% en efectivo / 3 cuotas sin interés', category: 'Hogar' },
];

export default function App() {
  const [currentUser, setCurrentUser] = useState(null);
  const [activeTab, setActiveTab] = useState('credencial');
  const [enrolledCourses, setEnrolledCourses] = useState([]);
  const [isMenuOpen, setIsMenuOpen] = useState(false);
  const [view, setView] = useState('login'); // 'login', 'register', 'app', 'admin'
  const [menuView, setMenuView] = useState(null); // null, 'contacto', 'nosotras', 'contenido'

  // Form states
  const [email, setEmail] = useState('');
  const [password, setPassword] = useState('');
  const [name, setName] = useState('');
  const [authError, setAuthError] = useState('');

  // Estados para el flujo de pago
  const [showPayment, setShowPayment] = useState(false);
  const [paymentState, setPaymentState] = useState('idle'); // 'idle', 'loading', 'success'

  // Cargar usuarios guardados en localStorage al iniciar
  useEffect(() => {
    const savedUsers = localStorage.getItem('ong_users');
    if (!savedUsers) {
      // Datos iniciales de prueba
      const initialUsers = [
        { memberId: '1001', name: 'María González', email: 'maria@gmail.com', isSubscribed: true, joinDate: '15 Ago 2026' },
        { memberId: '1002', name: 'Carla Pérez', email: 'carla@gmail.com', isSubscribed: false, joinDate: '20 Ago 2026' }
      ];
      localStorage.setItem('ong_users', JSON.stringify(initialUsers));
    }
  }, []);

  const handleLogin = (e) => {
    e.preventDefault();
    setAuthError('');
    if (email === 'admin@ong.org' && password === 'admin') {
      setCurrentUser({ name: 'Administrador', email, role: 'admin' });
      setView('admin');
      return;
    }

    const savedUsers = JSON.parse(localStorage.getItem('ong_users') || '[]');
    const foundUser = savedUsers.find(u => u.email === email);

    if (foundUser) {
      setCurrentUser({ ...foundUser, role: 'user' });
      setView('app');
    } else if (email && password) {
      const newId = (1000 + savedUsers.length + 1).toString();
      const newUser = {
        memberId: newId,
        name: email.split('@')[0],
        email,
        isSubscribed: false,
        joinDate: new Date().toLocaleDateString(),
        role: 'user'
      };
      savedUsers.push(newUser);
      localStorage.setItem('ong_users', JSON.stringify(savedUsers));
      setCurrentUser(newUser);
      setView('app');
    } else {
      setAuthError('Por favor ingrese email y contraseña válidos.');
    }
  };

  const handleRegister = (e) => {
    e.preventDefault();
    setAuthError('');
    if (email && password && name) {
      const savedUsers = JSON.parse(localStorage.getItem('ong_users') || '[]');
      const newId = (1000 + savedUsers.length + 1).toString();
      const newUser = {
        memberId: newId,
        name,
        email,
        isSubscribed: false,
        joinDate: new Date().toLocaleDateString(),
        role: 'user'
      };
      savedUsers.push(newUser);
      localStorage.setItem('ong_users', JSON.stringify(savedUsers));
      setCurrentUser(newUser);
      setView('app');
    } else {
      setAuthError('Por favor complete todos los campos.');
    }
  };

  const handleLogout = () => {
    setCurrentUser(null);
    setView('login');
    setEmail('');
    setPassword('');
    setName('');
    setIsMenuOpen(false);
    setMenuView(null);
  };

  const toggleEnrollment = (courseId) => {
    if (enrolledCourses.includes(courseId)) {
      setEnrolledCourses(enrolledCourses.filter(id => id !== courseId));
    } else {
      setEnrolledCourses([...enrolledCourses, courseId]);
    }
  };

  const processPayment = () => {
    setPaymentState('loading');
    
    setTimeout(() => {
      setPaymentState('success');
      
      const savedUsers = JSON.parse(localStorage.getItem('ong_users') || '[]');
      const updatedUsers = savedUsers.map(u => {
        if (u.email === currentUser.email) {
          return { ...u, isSubscribed: true };
        }
        return u;
      });
      localStorage.setItem('ong_users', JSON.stringify(updatedUsers));

      setTimeout(() => {
        setCurrentUser({ ...currentUser, isSubscribed: true });
        setShowPayment(false);
        setPaymentState('idle');
      }, 2000);
    }, 2500);
  };

  const renderAuth = () => (
    <div className="min-h-screen bg-gray-900 flex flex-col justify-center px-6 py-12 lg:px-8">
      <div className="sm:mx-auto sm:w-full sm:max-w-md text-center">
        <div className="inline-block bg-black p-4 rounded-xl border border-gray-800 shadow-2xl mb-4">
          <h1 className="font-black text-3xl tracking-tighter uppercase leading-none" style={{ textShadow: '0 0 8px rgba(255,255,255,0.8), 0 0 2px #ffffff' }}>
            <span className="text-white">mujeres</span><span className="text-red-600">con</span><span className="text-white">oficios</span>
          </h1>
          <p className="text-xs text-gray-400 uppercase tracking-widest mt-1 font-semibold">Credencial Digital</p>
        </div>
        <h2 className="text-xl font-bold text-white">
          {view === 'login' ? 'Iniciar Sesión en tu cuenta' : 'Registro de Nueva Socia'}
        </h2>
      </div>

      <div className="mt-8 sm:mx-auto sm:w-full sm:max-w-md">
        <div className="bg-white py-8 px-6 shadow-2xl rounded-2xl sm:px-10">
          {authError && (
            <div className="mb-4 bg-red-50 border-l-4 border-red-500 p-3 text-sm text-red-700">
              {authError}
            </div>
          )}

          {view === 'login' ? (
            <form className="space-y-6" onSubmit={handleLogin}>
              <div>
                <label className="block text-sm font-medium text-gray-700">Correo Electrónico</label>
                <div className="mt-1 relative rounded-md shadow-sm">
                  <div className="absolute inset-y-0 left-0 pl-3 flex items-center pointer-events-none">
                    <Mail className="h-5 w-5 text-gray-400" />
                  </div>
                  <input
                    type="email"
                    required
                    value={email}
                    onChange={(e) => setEmail(e.target.value)}
                    className="block w-full pl-10 pr-3 py-2 border border-gray-300 rounded-lg focus:ring-red-500 focus:border-red-500 text-sm"
                    placeholder="tucorreo@email.com"
                  />
                </div>
              </div>

              <div>
                <label className="block text-sm font-medium text-gray-700">Contraseña</label>
                <div className="mt-1 relative rounded-md shadow-sm">
                  <div className="absolute inset-y-0 left-0 pl-3 flex items-center pointer-events-none">
                    <Lock className="h-5 w-5 text-gray-400" />
                  </div>
                  <input
                    type="password"
                    required
                    value={password}
                    onChange={(e) => setPassword(e.target.value)}
                    className="block w-full pl-10 pr-3 py-2 border border-gray-300 rounded-lg focus:ring-red-500 focus:border-red-500 text-sm"
                    placeholder="••••••••"
                  />
              
                </div>
              </div>

              <button
                type="submit"
                className="w-full flex justify-center py-3 px-4 border border-transparent rounded-lg shadow-md text-sm font-bold text-white bg-red-600 hover:bg-red-700 focus:outline-none transition-colors"
              >
                Ingresar a la App
              </button>

              <div className="text-center mt-4">
                <button
                  type="button"
                  onClick={() => { setView('register'); setAuthError(''); }}
                  className="text-sm text-red-600 hover:underline font-medium"
                >
                  ¿No tienes cuenta? Regístrate aquí
                </button>
              </div>
            </form>
          ) : (
            <form className="space-y-6" onSubmit={handleRegister}>
              <div>
                <label className="block text-sm font-medium text-gray-700">Nombre y Apellido</label>
                <input
                  type="text"
                  required
                  value={name}
                  onChange={(e) => setName(e.target.value)}
                  className="mt-1 block w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-red-500 focus:border-red-500 text-sm"
                  placeholder="Ej. María González"
                />
              </div>

              <div>
                <label className="block text-sm font-medium text-gray-700">Correo Electrónico</label>
                <input
                  type="email"
                  required
                  value={email}
                  onChange={(e) => setEmail(e.target.value)}
                  className="mt-1 block w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-red-500 focus:border-red-500 text-sm"
                  placeholder="tucorreo@email.com"
                />
              </div>

              <div>
                <label className="block text-sm font-medium text-gray-700">Contraseña</label>
                <input
                  type="password"
                  required
                  value={password}
                  onChange={(e) => setPassword(e.target.value)}
                  className="mt-1 block w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-red-500 focus:border-red-500 text-sm"
                  placeholder="••••••••"
                />
              </div>

              <button
                type="submit"
                className="w-full flex justify-center py-3 px-4 border border-transparent rounded-lg shadow-md text-sm font-bold text-white bg-red-600 hover:bg-red-700 focus:outline-none transition-colors"
              >
                Crear Cuenta de Socia
              </button>

              <div className="text-center mt-4">
                <button
                  type="button"
                  onClick={() => { setView('login'); setAuthError(''); }}
                  className="text-sm text-gray-600 hover:underline font-medium"
                >
                  ¿Ya tienes cuenta? Inicia sesión
                </button>
              </div>
            </form>
          )}
        </div>
      </div>
    </div>
  );

  const renderAdmin = () => {
    const savedUsers = JSON.parse(localStorage.getItem('ong_users') || '[]');
    const activeDonors = savedUsers.filter(u => u.isSubscribed);

    return (
      <div className="min-h-screen bg-gray-100">
        <nav className="bg-black text-white p-4 shadow-md flex justify-between items-center">
          <h1 className="font-bold text-xl uppercase tracking-tighter" style={{ textShadow: '0 0 6px rgba(255,255,255,0.7)' }}>
            <span>mujeres</span><span className="text-red-600">con</span><span>oficios</span>
          </h1>
          <button onClick={handleLogout} className="flex items-center space-x-2 bg-gray-800 px-3 py-1.5 rounded-lg text-sm hover:bg-gray-700 transition-colors">
            <LogOut size={16} /> <span>Salir</span>
          </button>
        </nav>

        <div className="p-6 max-w-6xl mx-auto space-y-6">
          <div className="grid grid-cols-1 md:grid-cols-3 gap-6">
            <div className="bg-white p-6 rounded-xl shadow-sm border-l-4 border-black">
              <h3 className="text-gray-500 font-medium text-sm">Socias Totales Registradas</h3>
              <p className="text-3xl font-extrabold text-gray-900 mt-2">{savedUsers.length}</p>
            </div>
            <div className="bg-white p-6 rounded-xl shadow-sm border-l-4 border-green-500">
              <h3 className="text-gray-500 font-medium text-sm">Socias Activas (Cuota Al Día)</h3>
              <p className="text-3xl font-extrabold text-gray-900 mt-2">{activeDonors.length}</p>
            </div>
            <div className="bg-white p-6 rounded-xl shadow-sm border-l-4 border-red-600">
              <h3 className="text-gray-500 font-medium text-sm">Recaudación Mensual Estimada</h3>
              <p className="text-3xl font-extrabold text-gray-900 mt-2">${(activeDonors.length * 5000).toLocaleString()} ARS</p>
            </div>
          </div>

          <div className="bg-white rounded-xl shadow-sm overflow-hidden border border-gray-200">
            <div className="px-6 py-4 border-b border-gray-200 flex justify-between items-center bg-gray-50">
              <h3 className="text-lg font-bold text-gray-800">Base de Datos de Asociadas</h3>
              <span className="text-xs bg-red-100 text-red-700 px-3 py-1 rounded-full font-bold">Tiempo Real</span>
            </div>
            <div className="overflow-x-auto">
              <table className="min-w-full divide-y divide-gray-200">
                <thead className="bg-gray-50">
                  <tr>
                    <th className="px-6 py-3 text-left text-xs font-semibold text-gray-500 uppercase tracking-wider">Nº Socia</th>
                    <th className="px-6 py-3 text-left text-xs font-semibold text-gray-500 uppercase tracking-wider">Nombre</th>
                    <th className="px-6 py-3 text-left text-xs font-semibold text-gray-500 uppercase tracking-wider">Email</th>
                    <th className="px-6 py-3 text-left text-xs font-semibold text-gray-500 uppercase tracking-wider">Estado Cuota</th>
                    <th className="px-6 py-3 text-left text-xs font-semibold text-gray-500 uppercase tracking-wider">Fecha Alta</th>
                  </tr>
                </thead>
                <tbody className="bg-white divide-y divide-gray-200">
                  {savedUsers.length === 0 ? (
                    <tr>
                      <td colSpan="5" className="px-6 py-6 text-center text-gray-500">No hay asociadas registradas.</td>
                    </tr>
                  ) : (
                    savedUsers.map((row, i) => (
                      <tr key={i} className="hover:bg-gray-50">
                        <td className="px-6 py-4 whitespace-nowrap text-sm font-mono font-bold text-red-600">#{row.memberId}</td>
                        <td className="px-6 py-4 whitespace-nowrap text-sm font-medium text-gray-900">{row.name}</td>
                        <td className="px-6 py-4 whitespace-nowrap text-sm text-gray-500">{row.email}</td>
                        <td className="px-6 py-4 whitespace-nowrap">
                          <span className={`px-2.5 py-1 inline-flex text-xs font-bold rounded-full ${row.isSubscribed ? 'bg-green-100 text-green-800' : 'bg-red-100 text-red-800'}`}>
                            {row.isSubscribed ? 'Activa ($5.000)' : 'Inactiva'}
                          </span>
                        </td>
                        <td className="px-6 py-4 whitespace-nowrap text-sm text-gray-500">{row.joinDate}</td>
                      </tr>
                    ))
                  )}
                </tbody>
              </table>
            </div>
          </div>
        </div>
      </div>
    );
  };

  const renderCredencial = () => (
    <div className="p-4 space-y-6 max-w-md mx-auto">
      <div className="flex justify-between items-center">
        <h2 className="text-xl font-extrabold text-gray-900">Mi Credencial Digital</h2>
        <span className="text-xs bg-gray-200 text-gray-700 px-2.5 py-1 rounded-full font-mono font-bold">
          ID: #{currentUser.memberId}
        </span>
      </div>
      
      {!currentUser.isSubscribed && (
        <div className="bg-amber-50 border-l-4 border-amber-500 p-4 rounded-xl shadow-sm space-y-3">
          <div className="flex items-start">
            <AlertCircle className="w-5 h-5 text-amber-600 mr-2 flex-shrink-0 mt-0.5" />
            <div>
              <p className="text-sm font-bold text-amber-800">Credencial Inactiva</p>
              <p className="text-xs text-amber-700 mt-0.5">Realiza tu aporte mensual de $5.000 para habilitar los descuentos en comercios amigos.</p>
            </div>
          </div>
          <button
            onClick={() => setShowPayment(true)}
            className="w-full bg-red-600 hover:bg-red-700 text-white font-bold py-2.5 px-4 rounded-lg text-sm shadow transition-colors flex items-center justify-center space-x-2"
          >
            <CreditCard size={16} />
            <span>Pagar Cuota Mensual ($5.000)</span>
          </button>
        </div>
      )}

      {/* Credencial Exacta */}
      <div className={`w-full rounded-2xl shadow-xl overflow-hidden border-2 border-gray-200 bg-white transition-all ${!currentUser.isSubscribed ? 'opacity-90' : ''}`}>
        
        {/* Cabecera Negra con Logo y Sombreo Blanco en las Letras */}
        <div className="bg-black py-4 px-6 text-center border-b-4 border-red-600">
          <h3 className="font-black text-2xl tracking-tight uppercase leading-none" style={{ textShadow: '0 0 8px rgba(255,255,255,0.8), 0 0 2px #ffffff' }}>
            <span className="text-white">mujeres</span><span className="text-red-600">con</span><span className="text-white">oficios</span>
          </h3>
          <p className="text-xs text-white font-bold tracking-widest mt-1.5 uppercase">SOCIA ACTIVA - Credencial Digital</p>
        </div>

        {/* Cuerpo de la Credencial */}
        <div className="p-5 space-y-4">
          <div className="flex justify-between items-start">
            <div className="space-y-2 flex-1 pr-2">
              <div>
                <p className="text-xs text-gray-500 font-semibold uppercase tracking-wider">Nombre y Apellido:</p>
                <p className="text-lg font-black text-gray-900 border-b border-gray-300 pb-0.5">{currentUser.name}</p>
              </div>

              <div className="flex gap-4 pt-1">
                <div>
                  <p className="text-xs text-gray-500 font-semibold uppercase tracking-wider">Nº Socia:</p>
                  <p className="text-base font-mono font-bold text-red-600">#{currentUser.memberId}</p>
                </div>
                <div>
                  <p className="text-xs text-gray-500 font-semibold uppercase tracking-wider">Cuota mensual:</p>
                  <p className="text-base font-bold text-gray-900">$5.000</p>
                </div>
              </div>

              <div className="flex items-center gap-1.5 pt-1">
                <span className={`text-xs font-bold ${currentUser.isSubscribed ? 'text-green-600' : 'text-amber-600'}`}>
                  {currentUser.isSubscribed ? 'Válida con cuota al día' : 'Cuota pendiente de pago'}
                </span>
                {currentUser.isSubscribed && <CheckCircle2 size={16} className="text-green-600" />}
              </div>
            </div>

            {/* Código QR e Icono */}
            <div className="flex flex-col items-center justify-center bg-gray-50 p-2 rounded-xl border border-gray-200">
              <QrCode size={56} className="text-gray-800" />
              <span className="text-[10px] text-gray-500 font-medium mt-1">Código Digital</span>
            </div>
          </div>
        </div>

        {/* Pie Inferior Negativo */}
        <div className="bg-black text-white px-4 py-2.5 flex flex-col sm:flex-row justify-between items-center text-[11px] font-medium tracking-tight">
          <div className="flex items-center space-x-1.5">
            <Store size={14} className="text-red-500" />
            <span>Beneficios en comercios amigos</span>
          </div>
          <div className="flex items-center space-x-1.5 mt-1 sm:mt-0">
            <Phone size={14} className="text-red-500" />
            <span>Contacto (03564) 15 472324</span>
          </div>
        </div>
      </div>

      {currentUser.isSubscribed && (
        <div className="text-center">
          <span className="inline-block bg-green-50 text-green-700 text-xs font-bold px-3 py-1.5 rounded-full border border-green-200">
            ✓ Credencial activa y lista para presentar en locales adheridos
          </span>
        </div>
      )}
    </div>
  );

  const renderCursos = () => (
    <div className="p-4 space-y-4 max-w-md mx-auto pb-24">
      <div className="flex justify-between items-center">
        <h2 className="text-xl font-extrabold text-gray-900">Cursos y Talleres</h2>
        <span className="text-xs bg-red-100 text-red-700 px-2.5 py-1 rounded-full font-bold">Capacitación</span>
      </div>
      <p className="text-sm text-gray-600">Inscríbete en nuestros talleres de oficios con salida laboral.</p>
      
      <div className="space-y-4">
        {COURSES.map(course => {
          const isEnrolled = enrolledCourses.includes(course.id);
          return (
            <div key={course.id} className="bg-white rounded-xl shadow-sm border border-gray-200 p-4 space-y-3 hover:shadow-md transition-shadow">
              <div>
                <h3 className="font-bold text-base text-gray-900">{course.title}</h3>
                <p className="text-xs text-gray-500 mt-1 leading-relaxed">{course.description}</p>
              </div>
              <div className="flex items-center justify-between pt-2 border-t border-gray-100">
                <div className="text-xs text-gray-600 space-y-0.5">
                  <p><strong>Inicio:</strong> {course.date}</p>
                  <p><strong>Cupos:</strong> {course.spots} disponibles</p>
                </div>
                <button
                  onClick={() => toggleEnrollment(course.id)}
                  className={`px-4 py-2 rounded-lg font-bold text-xs transition-colors shadow-sm ${
                    isEnrolled 
                      ? 'bg-green-100 text-green-700 border border-green-300' 
                      : 'bg-red-600 text-white hover:bg-red-700'
                  }`}
                >
                  {isEnrolled ? 'Inscripta ✓' : 'Inscribirme'}
                </button>
              </div>
            </div>
          );
        })}
      </div>
    </div>
  );

  const renderComercios = () => (
    <div className="p-4 space-y-4 max-w-md mx-auto pb-24">
      <div className="flex justify-between items-center">
        <h2 className="text-xl font-extrabold text-gray-900">Comercios Adheridos</h2>
        <span className="text-xs bg-black text-white px-2.5 py-1 rounded-full font-bold">Descuentos</span>
      </div>
      <p className="text-sm text-gray-600">Presenta tu credencial activa en estos locales para acceder a los beneficios exclusivos.</p>
      
      <div className="space-y-3">
        {BUSINESSES.map(business => (
          <div key={business.id} className="bg-white rounded-xl shadow-sm border border-gray-200 p-4 flex items-start space-x-3.5">
            <div className="bg-red-50 p-2.5 rounded-xl flex-shrink-0 border border-red-100">
              <Store className="h-5 w-5 text-red-600" />
            </div>
            <div className="flex-1">
              <div className="flex justify-between items-start">
                <h3 className="font-bold text-sm text-gray-900">{business.name}</h3>
                <span className="px-2 py-0.5 bg-gray-100 text-[10px] font-bold text-gray-600 rounded-full">
                  {business.category}
                </span>
              </div>
              <p className="text-xs text-green-700 font-bold mt-1.5 bg-green-50 p-1.5 rounded-lg border border-green-100">
                {business.discount}
              </p>
            </div>
          </div>
        ))}
      </div>
    </div>
  );

  const renderContactoView = () => (
    <div className="p-4 space-y-4 max-w-md mx-auto pb-24">
      <div className="flex justify-between items-center">
        <h2 className="text-xl font-extrabold text-gray-900">Contacto</h2>
        <button onClick={() => setMenuView(null)} className="text-xs bg-gray-200 hover:bg-gray-300 px-3 py-1.5 rounded-lg font-bold text-gray-700 transition-colors">Volver</button>
      </div>
      <div className="bg-white rounded-2xl shadow-sm p-6 border border-gray-200 space-y-4 text-center">
        <div className="w-16 h-16 bg-red-50 text-red-600 rounded-full flex items-center justify-center mx-auto border border-red-100">
          <Mail size={32} />
        </div>
        <div>
          <h3 className="font-bold text-lg text-gray-900">Escríbenos</h3>
          <p className="text-sm text-gray-600 mt-1">Estamos para responder tus dudas sobre cursos, cuotas o comercios adheridos.</p>
        </div>
        <div className="bg-gray-50 p-4 rounded-xl border border-gray-200">
          <p className="text-xs text-gray-500 font-semibold uppercase">Correo Electrónico Oficial</p>
          <a href="mailto:mujeresconoficios@gmail.com" className="text-base font-bold text-red-600 hover:underline mt-1 block">
            mujeresconoficios@gmail.com
          </a>
        </div>
        <div className="bg-gray-50 p-4 rounded-xl border border-gray-200">
          <p className="text-xs text-gray-500 font-semibold uppercase">Teléfono / WhatsApp</p>
          <p className="text-base font-bold text-gray-900 mt-1">(03564) 15-472324</p>
        </div>
      </div>
    </div>
  );

  const renderNosotrasView = () => (
    <div className="p-4 space-y-4 max-w-md mx-auto pb-24">
      <div className="flex justify-between items-center">
        <h2 className="text-xl font-extrabold text-gray-900">Nosotras</h2>
        <button onClick={() => setMenuView(null)} className="text-xs bg-gray-200 hover:bg-gray-300 px-3 py-1.5 rounded-lg font-bold text-gray-700 transition-colors">Volver</button>
      </div>
      <div className="bg-white rounded-2xl shadow-sm p-6 border border-gray-200 space-y-4">
        <div>
          <h3 className="font-black text-xl tracking-tighter uppercase" style={{ textShadow: '0 0 6px rgba(255,255,255,0.7)' }}>
            <span className="text-black">mujeres</span><span className="text-red-600">con</span><span className="text-black">oficios</span>
          </h3>
          <p className="text-sm text-gray-600 mt-2 leading-relaxed">
            Somos una organización sin fines de lucro enfocada en la capacitación y empoderamiento de mujeres en oficios con alta demanda laboral, promoviendo la independencia económica y el desarrollo comunitario.
          </p>
        </div>
        <div className="border-t border-gray-100 pt-4 space-y-3">
          <p className="text-xs font-bold uppercase text-gray-500 tracking-wider">Nuestras Redes Sociales</p>
          <div className="space-y-2">
            <a 
              href="https://instagram.com" 
              target="_blank" 
              rel="noopener noreferrer" 
              className="flex items-center justify-between p-3 bg-gray-50 hover:bg-gray-100 rounded-xl border border-gray-200 text-sm font-bold text-gray-800 transition-colors"
            >
              <div className="flex items-center space-x-3">
                <div className="w-8 h-8 rounded-lg bg-pink-100 text-pink-600 flex items-center justify-center font-bold">IG</div>
                <span>Instagram Oficial</span>
              </div>
              <ArrowRight size={16} className="text-gray-400" />
            </a>
            <a 
              href="https://facebook.com" 
              target="_blank" 
              rel="noopener noreferrer" 
              className="flex items-center justify-between p-3 bg-gray-50 hover:bg-gray-100 rounded-xl border border-gray-200 text-sm font-bold text-gray-800 transition-colors"
            >
              <div className="flex items-center space-x-3">
                <div className="w-8 h-8 rounded-lg bg-blue-100 text-blue-600 flex items-center justify-center font-bold">FB</div>
                <span>Facebook Comunidad</span>
              </div>
              <ArrowRight size={16} className="text-gray-400" />
            </a>
            <a 
              href="https://whatsapp.com" 
              target="_blank" 
              rel="noopener noreferrer" 
              className="flex items-center justify-between p-3 bg-gray-50 hover:bg-gray-100 rounded-xl border border-gray-200 text-sm font-bold text-gray-800 transition-colors"
            >
              <div className="flex items-center space-x-3">
                <div className="w-8 h-8 rounded-lg bg-green-100 text-green-600 flex items-center justify-center font-bold">WA</div>
                <span>Canal de WhatsApp</span>
              </div>
              <ArrowRight size={16} className="text-gray-400" />
            </a>
          </div>
        </div>
      </div>
    </div>
  );

  const renderContenidoView = () => (
    <div className="p-4 space-y-5 max-w-md mx-auto pb-24">
      <div className="flex justify-between items-center">
        <h2 className="text-xl font-extrabold text-gray-900">Contenido Exclusivo</h2>
        <button onClick={() => setMenuView(null)} className="text-xs bg-gray-200 hover:bg-gray-300 px-3 py-1.5 rounded-lg font-bold text-gray-700 transition-colors">Volver</button>
      </div>

      <div className="space-y-3">
        <h3 className="text-sm font-bold text-gray-800 uppercase tracking-wide">Reseñas de Alumnas</h3>
        
        <div className="bg-white rounded-2xl p-4 shadow-sm border border-gray-200 space-y-2">
          <div className="flex items-center space-x-2">
            <div className="w-8 h-8 rounded-full bg-red-100 text-red-700 font-bold flex items-center justify-center text-xs">RS</div>
            <div>
              <p className="font-bold text-sm text-gray-900">Romina Silva</p>
              <p className="text-[10px] text-gray-500">Egresada de Electricidad Domiciliaria</p>
            </div>
          </div>
          <p className="text-xs text-gray-600 italic leading-relaxed">
            "Gracias al taller pude empezar a realizar instalaciones en casas de mis vecinas y generar mis propios ingresos. ¡Excelente grupo humano!"
          </p>
        </div>

        <div className="bg-white rounded-2xl p-4 shadow-sm border border-gray-200 space-y-2">
          <div className="flex items-center space-x-2">
            <div className="w-8 h-8 rounded-full bg-black text-white font-bold flex items-center justify-center text-xs">MV</div>
            <div>
              <p className="font-bold text-sm text-gray-900">Mariana Varela</p>
              <p className="text-[10px] text-gray-500">Egresada de Carpintería</p>
            </div>
          </div>
          <p className="text-xs text-gray-600 italic leading-relaxed">
            "Nunca había tocado una herramienta de banco y hoy armo mis propios muebles restaurados. Muy recomendable la ONG."
          </p>
        </div>
      </div>

      <div className="space-y-3 pt-2">
        <h3 className="text-sm font-bold text-gray-800 uppercase tracking-wide">Cursos Anteriores</h3>
        
        <div className="grid grid-cols-2 gap-3">
          <div className="bg-gray-200 rounded-xl overflow-hidden aspect-video relative flex items-center justify-center border border-gray-300">
            <div className="absolute inset-0 bg-gradient-to-t from-black/70 via-transparent to-transparent flex items-end p-2.5">
              <span className="text-[11px] font-bold text-white">Taller de Carpintería</span>
            </div>
            <div className="w-10 h-10 rounded-full bg-white/80 flex items-center justify-center shadow">
              <BookOpen size={20} className="text-red-600" />
            </div>
          </div>

          <div className="bg-gray-200 rounded-xl overflow-hidden aspect-video relative flex items-center justify-center border border-gray-300">
            <div className="absolute inset-0 bg-gradient-to-t from-black/70 via-transparent to-transparent flex items-end p-2.5">
              <span className="text-[11px] font-bold text-white">Electricidad Básica</span>
            </div>
            <div className="w-10 h-10 rounded-full bg-white/80 flex items-center justify-center shadow">
              <CheckCircle2 size={20} className="text-green-600" />
            </div>
          </div>

          <div className="bg-gray-200 rounded-xl overflow-hidden aspect-video relative flex items-center justify-center border border-gray-300">
            <div className="absolute inset-0 bg-gradient-to-t from-black/70 via-transparent to-transparent flex items-end p-2.5">
              <span className="text-[11px] font-bold text-white">Instalaciones Sanitarias</span>
            </div>
            <div className="w-10 h-10 rounded-full bg-white/80 flex items-center justify-center shadow">
              <Store size={20} className="text-blue-600" />
            </div>
          </div>

          <div className="bg-gray-200 rounded-xl overflow-hidden aspect-video relative flex items-center justify-center border border-gray-300">
            <div className="absolute inset-0 bg-gradient-to-t from-black/70 via-transparent to-transparent flex items-end p-2.5">
              <span className="text-[11px] font-bold text-white">Pastelería Artesanal</span>
            </div>
            <div className="w-10 h-10 rounded-full bg-white/80 flex items-center justify-center shadow">
              <Users size={20} className="text-amber-600" />
            </div>
          </div>
        </div>
      </div>
    </div>
  );

  const renderPaymentModal = () => {
    if (!showPayment) return null;

    return (
      <div className="fixed inset-0 z-50 flex items-center justify-center p-4 bg-black bg-opacity-70 backdrop-blur-xs">
        <div className="bg-white rounded-2xl shadow-2xl w-full max-w-md overflow-hidden">
          <div className="bg-black p-4 text-white flex justify-between items-center border-b-4 border-red-600">
            <h3 className="font-bold text-base">Suscripción Mensual Solidaria</h3>
            {paymentState === 'idle' && (
              <button onClick={() => setShowPayment(false)} className="text-gray-400 hover:text-white transition-colors">
                <X size={20} />
              </button>
            )}
          </div>
          
          <div className="p-6">
            {paymentState === 'idle' && (
              <div className="space-y-6">
                <div className="text-center bg-gray-50 p-4 rounded-xl border border-gray-200">
                  <p className="text-xs text-gray-500 font-bold uppercase tracking-wider">Aporte mensual</p>
                  <p className="text-3xl font-black text-gray-900 mt-1">$5.000 <span className="text-sm font-medium text-gray-500">ARS</span></p>
                  <p className="text-xs text-gray-600 mt-1">Habilita tu credencial y todos los beneficios de la red.</p>
                </div>
                
                <div className="bg-red-50 p-3.5 rounded-xl border border-red-100 text-xs text-red-800 flex items-start gap-2.5">
                  <ShieldCheck className="w-5 h-5 flex-shrink-0 text-red-600 mt-0.5" />
                  <p>Pago seguro procesado mediante pasarela oficial. Tu suscripción colabora directamente con los talleres de la ONG.</p>
                </div>

                <button
                  onClick={processPayment}
                  className="w-full flex items-center justify-center space-x-2 bg-[#009EE3] hover:bg-[#0089C7] text-white font-bold py-3 px-4 rounded-xl shadow-md transition-colors text-sm"
                >
                  <CreditCard size={18} />
                  <span>Pagar con Mercado Pago / Tarjeta</span>
                </button>
              </div>
            )}

            {paymentState === 'loading' && (
              <div className="flex flex-col items-center justify-center py-10 space-y-4">
                <Loader2 className="w-10 h-10 text-[#009EE3] animate-spin" />
                <p className="text-sm text-gray-700 font-medium text-center">Conectando con pasarela de pagos...<br/><span className="text-xs text-gray-500">Por favor aguarde un momento</span></p>
              </div>
            )}

            {paymentState === 'success' && (
              <div className="flex flex-col items-center justify-center py-8 space-y-3">
                <div className="w-14 h-14 bg-green-100 rounded-full flex items-center justify-center">
                  <CheckCircle2 className="w-8 h-8 text-green-600" />
                </div>
                <h4 className="text-lg font-bold text-gray-900">¡Pago Exitoso!</h4>
                <p className="text-xs text-gray-600 text-center px-4">Tu cuota mensual ha sido registrada correctamente. Tu credencial ya está activa.</p>
              </div>
            )}
          </div>
        </div>
      </div>
    );
  };

  if (view === 'login' || view === 'register') return renderAuth();
  if (view === 'admin') return renderAdmin();

  return (
    <div className="min-h-screen bg-gray-50 pb-20 font-sans">
      {renderPaymentModal()}
      
      {/* Top Header */}
      <header className="bg-black text-white px-4 py-3 sticky top-0 z-10 shadow-md flex justify-between items-center border-b-2 border-red-600">
        <h1 className="font-black text-lg tracking-tight uppercase flex items-center gap-1" style={{ textShadow: '0 0 6px rgba(255,255,255,0.7)' }}>
          <span>mujeres</span><span className="text-red-600">con</span><span>oficios</span>
        </h1>
        <button onClick={() => setIsMenuOpen(!isMenuOpen)} className="p-1.5 rounded-lg bg-gray-800 hover:bg-gray-700 text-white transition-colors">
          <Menu size={20} />
        </button>
      </header>

      {/* Side Menu Drawer */}
      {isMenuOpen && (
        <div className="fixed inset-0 z-50 flex">
          <div className="fixed inset-0 bg-black bg-opacity-60 transition-opacity" onClick={() => setIsMenuOpen(false)} />
          <div className="relative flex-1 flex flex-col max-w-xs w-full pt-5 pb-4 bg-white shadow-2xl">
            <div className="absolute top-0 right-0 -mr-12 pt-3">
              <button onClick={() => setIsMenuOpen(false)} className="ml-1 flex items-center justify-center h-10 w-10 rounded-full focus:outline-none">
                <X className="h-6 w-6 text-white" />
              </button>
            </div>
            <div className="flex items-center px-4 mb-4 border-b pb-4">
               <div className="h-10 w-10 rounded-full bg-red-100 flex items-center justify-center mr-3 font-bold text-red-600">
                  {currentUser.name.charAt(0).toUpperCase()}
               </div>
               <div>
                  <p className="font-bold text-sm text-gray-900">{currentUser.name}</p>
                  <p className="text-xs text-gray-500">{currentUser.email}</p>
               </div>
            </div>
            <div className="flex-1 px-3 space-y-1.5 overflow-y-auto">
              <div className="p-3 bg-gray-50 rounded-xl mb-3 border border-gray-200">
                <p className="text-xs text-gray-500 font-semibold uppercase">Número de Socia</p>
                <p className="text-base font-mono font-bold text-red-600">#{currentUser.memberId}</p>
              </div>

              <button 
                onClick={() => { setMenuView('contacto'); setIsMenuOpen(false); }}
                className="flex items-center px-3 py-2.5 text-sm font-bold rounded-xl text-gray-800 hover:bg-gray-100 w-full text-left transition-colors"
              >
                <Mail className="mr-3 h-5 w-5 text-red-600" />
                Contacto
              </button>

              <button 
                onClick={() => { setMenuView('nosotras'); setIsMenuOpen(false); }}
                className="flex items-center px-3 py-2.5 text-sm font-bold rounded-xl text-gray-800 hover:bg-gray-100 w-full text-left transition-colors"
              >
                <Users className="mr-3 h-5 w-5 text-red-600" />
                Nosotras (Redes)
              </button>

              <button 
                onClick={() => { setMenuView('contenido'); setIsMenuOpen(false); }}
                className="flex items-center px-3 py-2.5 text-sm font-bold rounded-xl text-gray-800 hover:bg-gray-100 w-full text-left transition-colors"
              >
                <BookOpen className="mr-3 h-5 w-5 text-red-600" />
                Contenido (Reseñas & Fotos)
              </button>

              <div className="border-t border-gray-200 pt-3 mt-3">
                <button 
                  onClick={handleLogout}
                  className="group flex items-center px-3 py-2.5 text-sm font-bold rounded-xl text-red-600 hover:bg-red-50 w-full text-left transition-colors"
                >
                  <LogOut className="mr-3 h-5 w-5 text-red-500" />
                  Cerrar Sesión
                </button>
              </div>
            </div>
          </div>
        </div>
      )}

      {/* Main Content Area */}
      <main className="max-w-md mx-auto relative pt-2">
        {menuView === 'contacto' && renderContactoView()}
        {menuView === 'nosotras' && renderNosotrasView()}
        {menuView === 'contenido' && renderContenidoView()}

        {menuView === null && (
          <>
            {activeTab === 'credencial' && renderCredencial()}
            {activeTab === 'cursos' && renderCursos()}
            {activeTab === 'comercios' && renderComercios()}
          </>
        )}
      </main>

      {/* Bottom Navigation Bar */}
      <nav className="fixed bottom-0 left-0 right-0 bg-white border-t border-gray-200 z-20 shadow-lg">
        <div className="max-w-md mx-auto flex justify-around py-1">
          <button 
            onClick={() => setActiveTab('credencial')}
            className={`flex flex-col items-center py-2 px-4 transition-colors ${activeTab === 'credencial' ? 'text-red-600 font-bold' : 'text-gray-500 hover:text-gray-700'}`}
          >
            <CreditCard size={22} className="mb-1" />
            <span className="text-[11px]">Credencial</span>
          </button>
          
          <button 
            onClick={() => setActiveTab('cursos')}
            className={`flex flex-col items-center py-2 px-4 transition-colors ${activeTab === 'cursos' ? 'text-red-600 font-bold' : 'text-gray-500 hover:text-gray-700'}`}
          >
            <BookOpen size={22} className="mb-1" />
            <span className="text-[11px]">Cursos</span>
          </button>
          
          <button 
            onClick={() => setActiveTab('comercios')}
            className={`flex flex-col items-center py-2 px-4 transition-colors ${activeTab === 'comercios' ? 'text-red-600 font-bold' : 'text-gray-500 hover:text-gray-700'}`}
          >
            <Store size={22} className="mb-1" />
            <span className="text-[11px]">Comercios</span>
          </button>
        </div>
      </nav>
    </div>
  );
}
