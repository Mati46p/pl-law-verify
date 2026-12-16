import PlLaw.Ext

/-! DU/2007/589: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2007_589
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1981/23" => .uchylony
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2001/1362" => .uchylony
  | "DU/2001/42" => .obowiazujacy
  | "DU/2001/811" => .obowiazujacy
  | "DU/2002/1673" => .obowiazujacy
  | "DU/2002/1679" => .obowiazujacy
  | "DU/2004/1001" => .uchylony
  | "DU/2006/1592" => .obowiazujacy
  | "DU/2007/589" => .obowiazujacy
  | "DU/2008/1656" => .obowiazujacy
  | "DU/2015/1240" => .obowiazujacy
  | "DU/2016/542" => .obowiazujacy
  | "DU/2016/868" => .obowiazujacy
  | "DU/2018/2215" => .obowiazujacy
  | "DU/2018/2232" => .uchylony
  | "DU/2018/305" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2020/2207" => .uchylony
  | "DU/2022/1854" => .uchylony
  | "DU/2022/2189" => .uchylony
  | "DU/2022/546" => .obowiazujacy
  | "DU/2023/1465" => .uchylony
  | "DU/2023/1523" => .obowiazujacy
  | "DU/2023/164" => .uchylony
  | "DU/2023/1667" => .obowiazujacy
  | "DU/2023/551" => .uchylony
  | "DU/2024/1089" => .obowiazujacy
  | "DU/2024/1222" => .obowiazujacy
  | "DU/2024/1228" => .obowiazujacy
  | "DU/2024/1243" => .obowiazujacy
  | "DU/2024/1544" => .obowiazujacy
  | "DU/2024/17" => .uchylony
  | "DU/2024/266" => .uchylony
  | "DU/2024/273" => .uchylony
  | "DU/2024/427" => .uchylony
  | "DU/2024/449" => .uchylony
  | "DU/2024/475" => .uchylony
  | "DU/2024/497" => .uchylony
  | "DU/2024/572" => .uchylony
  | "DU/2024/73" => .uchylony
  | "DU/2024/742" => .obowiazujacy
  | "DU/2024/834" => .obowiazujacy
  | "DU/2024/858" => .obowiazujacy
  | "DU/2024/859" => .obowiazujacy
  | "DU/2024/863" => .obowiazujacy
  | "DU/2024/97" => .uchylony
  | "DU/2024/977" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2024/834"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2007/589"⟩, ⟨1, "DU/2024/834"⟩, ⟨25, "DU/2015/1240"⟩, ⟨49, "DU/2001/42"⟩, ⟨53, "DU/2024/878"⟩, ⟨53, "DU/2024/1222"⟩, ⟨53, "DU/1974/141"⟩, ⟨72, "DU/2024/742"⟩, ⟨72, "DU/2024/858"⟩, ⟨72, "DU/2024/863"⟩, ⟨72, "DU/2024/1089"⟩, ⟨74, "DU/2024/1089"⟩, ⟨74, "DU/2016/542"⟩, ⟨87, "DU/2022/546"⟩, ⟨87, "DU/2001/811"⟩, ⟨89, "DU/2023/1667"⟩, ⟨89, "DU/2024/1243"⟩, ⟨89, "DU/2008/1656"⟩, ⟨92, "DU/1974/141"⟩, ⟨94, "DU/2016/868"⟩, ⟨104, "DU/2023/1523"⟩, ⟨104, "DU/2024/1544"⟩, ⟨105, "DU/2018/2215"⟩, ⟨106, "DU/1974/141"⟩, ⟨107, "DU/2024/834"⟩, ⟨107, "DU/2024/859"⟩, ⟨107, "DU/1997/348"⟩, ⟨108, "DU/2023/1667"⟩, ⟨108, "DU/2002/1679"⟩, ⟨109, "DU/2018/305"⟩, ⟨110, "DU/2018/2215"⟩, ⟨132, "DU/2008/1656"⟩, ⟨133, "DU/2008/1656"⟩, ⟨134, "DU/2002/1679"⟩, ⟨135, "DU/1960/168"⟩, ⟨140, "DU/2018/305"⟩, ⟨141, "DU/2016/868"⟩, ⟨142, "DU/2023/1523"⟩, ⟨143, "DU/2023/1523"⟩, ⟨144, "DU/2002/1679"⟩, ⟨145, "DU/2018/2215"⟩, ⟨152, "DU/2024/863"⟩, ⟨152, "DU/2024/1243"⟩, ⟨152, "DU/1998/887"⟩, ⟨152, "DU/2002/1673"⟩, ⟨174, "DU/2024/1544"⟩, ⟨174, "DU/2001/1148"⟩, ⟨218, "DU/2016/868"⟩, ⟨219, "DU/2023/1523"⟩, ⟨220, "DU/2023/1523"⟩, ⟨232, "DU/2002/1679"⟩, ⟨386, "DU/2024/1228"⟩, ⟨386, "DU/1997/553"⟩, ⟨419, "DU/1974/141"⟩, ⟨426, "DU/2024/834"⟩, ⟨426, "DU/2006/1592"⟩, ⟨436, "DU/2006/1592"⟩, ⟨447, "DU/2006/1592"⟩, ⟨492, "DU/1974/141"⟩, ⟨501, "DU/1974/141"⟩, ⟨648, "DU/1964/296"⟩, ⟨675, "DU/1974/141"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2024/97"⟩, ⟨25, "DU/2018/2232"⟩, ⟨49, "DU/2023/551"⟩, ⟨53, "DU/2023/1465"⟩, ⟨72, "DU/2024/475"⟩, ⟨72, "DU/2004/1001"⟩, ⟨74, "DU/2022/1854"⟩, ⟨89, "DU/2023/164"⟩, ⟨94, "DU/2024/73"⟩, ⟨105, "DU/2024/427"⟩, ⟨106, "DU/2004/1001"⟩, ⟨107, "DU/2024/266"⟩, ⟨108, "DU/2020/2207"⟩, ⟨109, "DU/2024/449"⟩, ⟨135, "DU/2024/572"⟩, ⟨138, "DU/2004/1001"⟩, ⟨139, "DU/2004/1001"⟩, ⟨152, "DU/2024/497"⟩, ⟨152, "DU/2022/2189"⟩, ⟨174, "DU/2024/977"⟩, ⟨184, "DU/2004/1001"⟩, ⟨318, "DU/2004/1001"⟩, ⟨386, "DU/2024/17"⟩, ⟨426, "DU/2024/273"⟩, ⟨691, "DU/2001/1362"⟩, ⟨691, "DU/1981/23"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2007_589
