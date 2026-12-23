-- Novo procedimento: EMIVA (radiofrequência fracionada microagulhada robótica com LED)
-- Rodar no SQL Editor do Supabase. Depois, fazer um novo deploy para gerar a página /emiva-radiofrequencia-microagulhada-sp/
-- Preço, duração e número de sessões ficaram "na avaliação": ajuste no painel quando definir.
INSERT INTO public.treatments
  (id, name, description, category, popular, highlight, duration, price, image, benefits, technical_specs, post_care_tips, specialist)
VALUES (
  'emiva',
  'EMIVA (Microagulhamento Robótico)',
  'Radiofrequência fracionada microagulhada com LED integrado, para flacidez, rugas, poros dilatados, estrias e cicatrizes de acne, no rosto e no corpo. O microagulhamento motorizado leva a radiofrequência às camadas da derme para estimular colágeno e elastina, e o LED vermelho e infravermelho acompanha a recuperação da pele. Foto ilustrativa.',
  'facial',
  false,
  true,
  'Sob avaliação',
  '',
  '/emiva/emiva-rosto-ilustrativa.jpg',
  ARRAY[
    'Estímulo de colágeno e elastina',
    'Tratamento de flacidez no rosto e no corpo',
    'Melhora de textura, poros dilatados e rugas',
    'Protocolos para estrias e cicatrizes de acne',
    'LED vermelho (623 nm) e infravermelho (860 nm) integrado'
  ],
  jsonb_build_object(
    'indicatedFor', 'Flacidez, rugas, rejuvenescimento, poros dilatados, estrias e cicatrizes de acne (rosto e corpo)',
    'recovery', 'A pele pode ficar avermelhada depois da sessão. O tempo varia de pessoa para pessoa.',
    'resultsIn', 'Progressivos, conforme o colágeno se forma. O resultado varia de pessoa para pessoa.',
    'sessionsRequired', 'Definido na avaliação'
  ),
  ARRAY[
    'Use protetor solar e evite sol direto nos primeiros dias',
    'Mantenha a pele limpa e hidratada',
    'Siga as orientações da profissional sobre ácidos, maquiagem e exercícios'
  ],
  NULL
)
ON CONFLICT (id) DO NOTHING;
