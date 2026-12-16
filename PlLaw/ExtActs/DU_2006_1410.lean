import PlLaw.Ext

/-! DU/2006/1410: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2006_1410
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/93" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1982/19" => .obowiazujacy
  | "DU/1989/163" => .obowiazujacy
  | "DU/1991/351" => .obowiazujacy
  | "DU/1997/152" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/2001/1198" => .obowiazujacy
  | "DU/2002/1112" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2007/590" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2009/417" => .obowiazujacy
  | "DU/2009/419" => .obowiazujacy
  | "DU/2010/618" => .obowiazujacy
  | "DU/2011/1092" => .obowiazujacy
  | "DU/2011/1240" => .obowiazujacy
  | "DU/2011/1241" => .obowiazujacy
  | "DU/2011/1368" => .obowiazujacy
  | "DU/2011/151" => .obowiazujacy
  | "DU/2011/654" => .obowiazujacy
  | "DU/2011/657" => .obowiazujacy
  | "DU/2011/981" => .obowiazujacy
  | "DU/2013/1635" => .obowiazujacy
  | "DU/2016/65" => .obowiazujacy
  | "DU/2016/904" => .obowiazujacy
  | "DU/2017/59" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2019/399" => .obowiazujacy
  | "DU/2021/1559" => .obowiazujacy
  | "DU/2021/2490" => .obowiazujacy
  | "DU/2022/2705" => .obowiazujacy
  | "DU/2024/1221" => .obowiazujacy
  | "DU/2025/637" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨16, "DU/1997/152"⟩, ⟨29, "DU/2013/1635"⟩, ⟨31, "DU/2013/1635"⟩, ⟨34, "DU/1997/553"⟩, ⟨39, "DU/1964/93"⟩, ⟨42, "DU/2017/59"⟩, ⟨48, "DU/1982/19"⟩, ⟨78, "DU/2011/1368"⟩, ⟨79, "DU/2021/2490"⟩, ⟨108, "DU/2011/1241"⟩, ⟨109, "DU/2011/1240"⟩, ⟨110, "DU/2011/981"⟩, ⟨111, "DU/2011/1368"⟩, ⟨119, "DU/2022/2705"⟩, ⟨226, "DU/2011/654"⟩, ⟨226, "DU/2010/618"⟩, ⟨327, "DU/2011/654"⟩, ⟨327, "DU/2011/1092"⟩, ⟨372, "DU/2013/1635"⟩, ⟨410, "DU/2001/1198"⟩, ⟨430, "DU/2011/654"⟩, ⟨433, "DU/2011/654"⟩, ⟨435, "DU/2011/657"⟩, ⟨505, "DU/2024/1221"⟩, ⟨506, "DU/1989/163"⟩, ⟨510, "DU/2011/657"⟩, ⟨518, "DU/2011/657"⟩, ⟨521, "DU/2009/419"⟩, ⟨523, "DU/2011/657"⟩, ⟨525, "DU/2009/417"⟩, ⟨536, "DU/2009/417"⟩, ⟨544, "DU/2013/1635"⟩, ⟨545, "DU/2013/1635"⟩, ⟨551, "DU/2013/1635"⟩, ⟨552, "DU/2001/1198"⟩, ⟨567, "DU/2013/1635"⟩, ⟨574, "DU/1974/141"⟩, ⟨633, "DU/2019/2019"⟩, ⟨639, "DU/2002/1112"⟩, ⟨641, "DU/2002/1112"⟩, ⟨666, "DU/2007/590"⟩, ⟨666, "DU/2011/654"⟩, ⟨764, "DU/2007/590"⟩, ⟨784, "DU/2004/2135"⟩, ⟨790, "DU/2011/654"⟩, ⟨795, "DU/1974/141"⟩, ⟨840, "DU/2011/151"⟩, ⟨848, "DU/2002/1112"⟩, ⟨894, "DU/2009/1240"⟩, ⟨909, "DU/2009/1240"⟩, ⟨965, "DU/1991/351"⟩, ⟨968, "DU/1991/351"⟩, ⟨970, "DU/2016/904"⟩, ⟨972, "DU/1991/351"⟩, ⟨974, "DU/2016/904"⟩, ⟨976, "DU/2016/65"⟩, ⟨993, "DU/2011/654"⟩, ⟨997, "DU/2004/2135"⟩, ⟨1008, "DU/2004/2135"⟩, ⟨1027, "DU/2004/2135"⟩, ⟨1036, "DU/2009/1240"⟩, ⟨1075, "DU/2025/637"⟩, ⟨1170, "DU/2019/399"⟩, ⟨1170, "DU/2021/1559"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2006_1410
