import PlLaw.Ext

/-! DU/2021/1718: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2021_1718
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1985/91" => .obowiazujacy
  | "DU/1991/131" => .obowiazujacy
  | "DU/1991/27" => .obowiazujacy
  | "DU/1995/713" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/724" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2002/1679" => .obowiazujacy
  | "DU/2004/622" => .obowiazujacy
  | "DU/2004/625" => .obowiazujacy
  | "DU/2004/880" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2015/222" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2020/2207" => .uchylony
  | "DU/2021/1718" => .obowiazujacy
  | "DU/2022/1138" => .uchylony
  | "DU/2022/1726" => .obowiazujacy
  | "DU/2022/2073" => .uchylony
  | "DU/2022/2185" => .obowiazujacy
  | "DU/2022/2375" => .obowiazujacy
  | "DU/2022/2651" => .uchylony
  | "DU/2022/479" => .uchylony
  | "DU/2022/572" => .uchylony
  | "DU/2022/883" => .obowiazujacy
  | "DU/2022/916" => .uchylony
  | "DU/2023/1059" => .obowiazujacy
  | "DU/2023/1075" => .obowiazujacy
  | "DU/2023/1082" => .uchylony
  | "DU/2023/1094" => .uchylony
  | "DU/2023/1113" => .obowiazujacy
  | "DU/2023/1123" => .obowiazujacy
  | "DU/2023/1234" => .obowiazujacy
  | "DU/2023/1273" => .obowiazujacy
  | "DU/2023/154" => .uchylony
  | "DU/2023/475" => .uchylony
  | "DU/2023/57" => .uchylony
  | "DU/2023/775" => .uchylony
  | "DU/2023/803" => .obowiazujacy
  | "DU/2023/960" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2021/1718"⟩, ⟨0, "DU/2022/2375"⟩, ⟨0, "DU/2000/718"⟩, ⟨2, "DU/2021/1718"⟩, ⟨3, "DU/2022/2375"⟩, ⟨22, "DU/1991/131"⟩, ⟨25, "DU/1991/131"⟩, ⟨47, "DU/2023/1113"⟩, ⟨47, "DU/2008/1227"⟩, ⟨53, "DU/2023/803"⟩, ⟨53, "DU/1960/168"⟩, ⟨81, "DU/2023/1123"⟩, ⟨81, "DU/2023/1234"⟩, ⟨81, "DU/2005/565"⟩, ⟨105, "DU/2022/883"⟩, ⟨105, "DU/2023/1273"⟩, ⟨105, "DU/1985/91"⟩, ⟨105, "DU/2015/222"⟩, ⟨106, "DU/1995/713"⟩, ⟨114, "DU/2022/1726"⟩, ⟨114, "DU/2022/2185"⟩, ⟨114, "DU/2022/2375"⟩, ⟨115, "DU/2022/2375"⟩, ⟨116, "DU/2022/1726"⟩, ⟨116, "DU/2022/2185"⟩, ⟨116, "DU/2022/2375"⟩, ⟨116, "DU/2004/880"⟩, ⟨167, "DU/2004/880"⟩, ⟨168, "DU/2022/2375"⟩, ⟨168, "DU/1997/553"⟩, ⟨168, "DU/1997/724"⟩, ⟨168, "DU/2004/880"⟩, ⟨192, "DU/2004/880"⟩, ⟨193, "DU/1997/553"⟩, ⟨199, "DU/1985/91"⟩, ⟨247, "DU/1991/27"⟩, ⟨269, "DU/1991/27"⟩, ⟨349, "DU/1966/151"⟩, ⟨396, "DU/2002/1679"⟩, ⟨405, "DU/1997/926"⟩, ⟨410, "DU/2004/880"⟩, ⟨427, "DU/2008/1227"⟩, ⟨450, "DU/1997/926"⟩, ⟨458, "DU/2023/1075"⟩, ⟨458, "DU/2004/625"⟩, ⟨474, "DU/2023/1059"⟩, ⟨474, "DU/2004/622"⟩, ⟨487, "DU/2004/622"⟩, ⟨489, "DU/2004/622"⟩, ⟨500, "DU/2004/622"⟩, ⟨501, "DU/2004/622"⟩, ⟨518, "DU/2008/1227"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨22, "DU/2023/960"⟩, ⟨47, "DU/2023/1094"⟩, ⟨53, "DU/2023/775"⟩, ⟨81, "DU/2023/57"⟩, ⟨105, "DU/2023/475"⟩, ⟨106, "DU/2023/1082"⟩, ⟨114, "DU/2022/916"⟩, ⟨116, "DU/2022/916"⟩, ⟨168, "DU/2022/1138"⟩, ⟨168, "DU/2022/572"⟩, ⟨247, "DU/2023/154"⟩, ⟨349, "DU/2022/479"⟩, ⟨396, "DU/2020/2207"⟩, ⟨405, "DU/2022/2651"⟩, ⟨474, "DU/2022/2073"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2021_1718
