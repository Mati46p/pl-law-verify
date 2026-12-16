import PlLaw.Ext

/-! DU/2018/1560: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2018_1560
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1983/173" => .obowiazujacy
  | "DU/1985/60" => .obowiazujacy
  | "DU/1991/425" => .obowiazujacy
  | "DU/1995/59" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/43" => .obowiazujacy
  | "DU/1997/44" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/2001/1198" => .obowiazujacy
  | "DU/2001/1381" => .obowiazujacy
  | "DU/2001/43" => .obowiazujacy
  | "DU/2002/1112" => .obowiazujacy
  | "DU/2002/1204" => .obowiazujacy
  | "DU/2002/676" => .obowiazujacy
  | "DU/2003/789" => .obowiazujacy
  | "DU/2004/1800" => .uchylony
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2006/709" => .obowiazujacy
  | "DU/2007/590" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2011/1092" => .obowiazujacy
  | "DU/2011/1368" => .obowiazujacy
  | "DU/2011/654" => .obowiazujacy
  | "DU/2011/981" => .obowiazujacy
  | "DU/2016/542" => .obowiazujacy
  | "DU/2016/904" => .obowiazujacy
  | "DU/2018/1560" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2021/2333" => .obowiazujacy
  | "DU/2022/655" => .obowiazujacy
  | "DU/2023/1703" => .obowiazujacy
  | "DU/2024/1221" => .obowiazujacy
  | "DU/2024/1222" => .obowiazujacy
  | "DU/2025/1017" => .obowiazujacy
  | "DU/2025/1069" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨5, "DU/2024/1221"⟩, ⟨22, "DU/2005/565"⟩, ⟨23, "DU/2002/1204"⟩, ⟨36, "DU/2009/1240"⟩, ⟨44, "DU/1997/43"⟩, ⟨58, "DU/1960/168"⟩, ⟨131, "DU/1983/173"⟩, ⟨132, "DU/2007/590"⟩, ⟨195, "DU/2016/542"⟩, ⟨204, "DU/2005/565"⟩, ⟨205, "DU/2011/1092"⟩, ⟨206, "DU/1995/59"⟩, ⟨209, "DU/2005/565"⟩, ⟨212, "DU/2007/590"⟩, ⟨222, "DU/2018/646"⟩, ⟨306, "DU/2007/590"⟩, ⟨320, "DU/2007/590"⟩, ⟨333, "DU/2007/590"⟩, ⟨334, "DU/2022/655"⟩, ⟨337, "DU/2009/1240"⟩, ⟨344, "DU/1997/43"⟩, ⟨351, "DU/2023/1703"⟩, ⟨352, "DU/2023/1703"⟩, ⟨354, "DU/2009/1240"⟩, ⟨358, "DU/2007/590"⟩, ⟨359, "DU/2007/590"⟩, ⟨367, "DU/2016/904"⟩, ⟨368, "DU/2006/709"⟩, ⟨412, "DU/2007/590"⟩, ⟨428, "DU/2016/904"⟩, ⟨430, "DU/2001/1198"⟩, ⟨439, "DU/2024/1221"⟩, ⟨530, "DU/2009/1240"⟩, ⟨603, "DU/2018/646"⟩, ⟨605, "DU/2018/646"⟩, ⟨606, "DU/2011/1092"⟩, ⟨662, "DU/2024/1221"⟩, ⟨668, "DU/2021/2333"⟩, ⟨767, "DU/2021/2333"⟩, ⟨923, "DU/2018/1560"⟩, ⟨923, "DU/2011/981"⟩, ⟨923, "DU/1997/348"⟩, ⟨923, "DU/2002/1112"⟩, ⟨923, "DU/2003/789"⟩, ⟨923, "DU/2001/43"⟩, ⟨923, "DU/1997/44"⟩, ⟨923, "DU/2011/1368"⟩, ⟨923, "DU/1985/60"⟩, ⟨923, "DU/1997/939"⟩, ⟨923, "DU/2005/1538"⟩, ⟨923, "DU/2011/654"⟩, ⟨923, "DU/2001/1381"⟩, ⟨925, "DU/2024/1222"⟩, ⟨927, "DU/2025/1069"⟩, ⟨933, "DU/2002/676"⟩, ⟨934, "DU/1991/425"⟩, ⟨936, "DU/2007/590"⟩, ⟨937, "DU/2025/1017"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨935, "DU/2004/1800"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2018_1560
