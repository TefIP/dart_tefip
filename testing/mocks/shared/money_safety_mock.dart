const kRefusedAmounts = <double>[
  2.665,
  10.001,
  0,
  -1,
  double.nan,
  double.infinity,
  0.000000001,
];

const kUnaddressableReferenceIds = <String>[
  '',
  'PDV 1',
  'a/b',
  'a?b',
  'a#b',
  'a%b',
  'pedido-ção',
  '.',
  '..',
];

const kRefusedCallerNames = <String>['', 'Caixa\n1', 'Balcão'];

const kTerminalBusyBody =
    '{"code":503,"message":"Aplicativo ocupado realizando outra operação, tente mais tarde!"}';

const kProxyBodies = <String>['Service Unavailable', '', '{"message":"x"}'];
