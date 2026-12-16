import PlLaw.Ext

/-! DU/2004/287: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2004_287
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1997/724" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2004/287" => .obowiazujacy
  | "DU/2004/625" => .obowiazujacy
  | "DU/2006/1045" => .obowiazujacy
  | "DU/2006/1225" => .obowiazujacy
  | "DU/2006/127" => .obowiazujacy
  | "DU/2010/679" => .uchylony
  | "DU/2011/1092" => .obowiazujacy
  | "DU/2015/266" => .obowiazujacy
  | "DU/2016/1947" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2020/224" => .uchylony
  | "DU/2021/1565" => .uchylony
  | "DU/2022/1124" => .uchylony
  | "DU/2022/2629" => .uchylony
  | "DU/2022/2727" => .obowiazujacy
  | "DU/2023/1075" => .obowiazujacy
  | "DU/2023/1149" => .uchylony
  | "DU/2023/1414" => .obowiazujacy
  | "DU/2023/1448" => .uchylony
  | "DU/2023/1465" => .uchylony
  | "DU/2023/1580" => .uchylony
  | "DU/2023/1963" => .obowiazujacy
  | "DU/2023/2029" => .obowiazujacy
  | "DU/2023/221" => .uchylony
  | "DU/2023/412" => .obowiazujacy
  | "DU/2023/465" => .obowiazujacy
  | "DU/2023/588" => .obowiazujacy
  | "DU/2023/615" => .uchylony
  | "DU/2023/641" => .obowiazujacy
  | "DU/2023/803" => .obowiazujacy
  | "DU/2023/872" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2004/287"⟩, ⟨1, "DU/2022/2727"⟩, ⟨2, "DU/2023/412"⟩, ⟨3, "DU/2023/588"⟩, ⟨5, "DU/2022/2727"⟩, ⟨6, "DU/2023/412"⟩, ⟨7, "DU/2023/588"⟩, ⟨24, "DU/2006/1225"⟩, ⟨39, "DU/2023/1075"⟩, ⟨39, "DU/2004/625"⟩, ⟨40, "DU/2023/465"⟩, ⟨40, "DU/2015/266"⟩, ⟨62, "DU/2006/1225"⟩, ⟨122, "DU/1974/141"⟩, ⟨133, "DU/1974/141"⟩, ⟨143, "DU/1974/141"⟩, ⟨153, "DU/2023/641"⟩, ⟨153, "DU/2023/803"⟩, ⟨153, "DU/2023/1414"⟩, ⟨153, "DU/2023/2029"⟩, ⟨153, "DU/2018/646"⟩, ⟨263, "DU/1960/168"⟩, ⟨264, "DU/1960/168"⟩, ⟨280, "DU/2016/1947"⟩, ⟨352, "DU/1974/141"⟩, ⟨374, "DU/1974/141"⟩, ⟨399, "DU/1974/141"⟩, ⟨412, "DU/2015/266"⟩, ⟨427, "DU/2015/266"⟩, ⟨436, "DU/2015/266"⟩, ⟨483, "DU/2011/1092"⟩, ⟨485, "DU/2011/1092"⟩, ⟨531, "DU/2006/1225"⟩, ⟨664, "DU/1997/724"⟩, ⟨665, "DU/2006/127"⟩, ⟨666, "DU/2006/127"⟩, ⟨667, "DU/2006/127"⟩, ⟨668, "DU/2006/1045"⟩, ⟨694, "DU/2023/588"⟩, ⟨742, "DU/2023/1963"⟩, ⟨742, "DU/2001/1148"⟩, ⟨753, "DU/1974/141"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2022/2629"⟩, ⟨24, "DU/2023/1448"⟩, ⟨122, "DU/2023/1465"⟩, ⟨153, "DU/2023/221"⟩, ⟨280, "DU/2023/615"⟩, ⟨387, "DU/2021/1565"⟩, ⟨387, "DU/2010/679"⟩, ⟨483, "DU/2020/224"⟩, ⟨664, "DU/2023/1580"⟩, ⟨665, "DU/2023/872"⟩, ⟨668, "DU/2023/1149"⟩, ⟨742, "DU/2022/1124"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2004_287
