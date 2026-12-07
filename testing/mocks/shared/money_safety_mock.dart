final kAbntRoundingCases = <double, double>{
  2.665: 2.66,
  2.675: 2.68,
  1.125: 1.12,
  0.125: 0.12,
  2.6651: 2.67,
  2.664: 2.66,
  -2.665: -2.66,
  0.30000000000000004: 0.3,
  123456789.125: 123456789.12,
  10: 10,
  0: 0,
};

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
