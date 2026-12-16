import PlLaw.Ext

/-! DU/2025/1080: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2025_1080
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1985/49" => .obowiazujacy
  | "DU/1985/60" => .obowiazujacy
  | "DU/1989/163" => .obowiazujacy
  | "DU/1990/461" => .obowiazujacy
  | "DU/1991/131" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1995/78" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/44" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/1999/932" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2002/1112" => .obowiazujacy
  | "DU/2002/1270" => .obowiazujacy
  | "DU/2002/676" => .obowiazujacy
  | "DU/2003/1568" => .obowiazujacy
  | "DU/2003/717" => .obowiazujacy
  | "DU/2003/789" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2004/880" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2007/590" => .obowiazujacy
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2010/618" => .obowiazujacy
  | "DU/2011/654" => .obowiazujacy
  | "DU/2014/40" => .obowiazujacy
  | "DU/2017/1566" => .obowiazujacy
  | "DU/2018/1089" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2020/2320" => .obowiazujacy
  | "DU/2022/655" => .obowiazujacy
  | "DU/2025/1080" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨12, "DU/2002/676"⟩, ⟨15, "DU/1999/932"⟩, ⟨21, "DU/1999/932"⟩, ⟨26, "DU/1997/741"⟩, ⟨27, "DU/1991/131"⟩, ⟨28, "DU/2008/1227"⟩, ⟨29, "DU/2017/1566"⟩, ⟨30, "DU/2019/2019"⟩, ⟨33, "DU/1989/163"⟩, ⟨35, "DU/1999/932"⟩, ⟨50, "DU/2005/565"⟩, ⟨55, "DU/1997/741"⟩, ⟨65, "DU/2017/1566"⟩, ⟨66, "DU/1994/414"⟩, ⟨70, "DU/1997/44"⟩, ⟨71, "DU/2002/1112"⟩, ⟨72, "DU/1991/131"⟩, ⟨73, "DU/2003/1568"⟩, ⟨74, "DU/2003/1568"⟩, ⟨75, "DU/2004/880"⟩, ⟨76, "DU/2017/1566"⟩, ⟨77, "DU/2004/880"⟩, ⟨79, "DU/2007/590"⟩, ⟨81, "DU/2018/1089"⟩, ⟨82, "DU/2017/1566"⟩, ⟨83, "DU/2003/789"⟩, ⟨84, "DU/1995/78"⟩, ⟨86, "DU/1985/49"⟩, ⟨87, "DU/1985/60"⟩, ⟨88, "DU/1990/461"⟩, ⟨92, "DU/2009/1240"⟩, ⟨95, "DU/2004/880"⟩, ⟨96, "DU/2004/880"⟩, ⟨97, "DU/2004/880"⟩, ⟨128, "DU/2020/2320"⟩, ⟨147, "DU/1997/741"⟩, ⟨149, "DU/2003/717"⟩, ⟨150, "DU/1997/44"⟩, ⟨151, "DU/1991/131"⟩, ⟨184, "DU/1997/741"⟩, ⟨199, "DU/1960/168"⟩, ⟨209, "DU/2020/2320"⟩, ⟨211, "DU/1960/168"⟩, ⟨212, "DU/2002/1270"⟩, ⟨215, "DU/1960/168"⟩, ⟨217, "DU/1994/414"⟩, ⟨218, "DU/1960/168"⟩, ⟨219, "DU/1960/168"⟩, ⟨220, "DU/2004/2135"⟩, ⟨220, "DU/2011/654"⟩, ⟨221, "DU/2003/717"⟩, ⟨222, "DU/1997/348"⟩, ⟨232, "DU/1995/78"⟩, ⟨233, "DU/2004/880"⟩, ⟨238, "DU/2019/2019"⟩, ⟨239, "DU/2019/2019"⟩, ⟨245, "DU/1994/414"⟩, ⟨247, "DU/2004/2135"⟩, ⟨248, "DU/2003/717"⟩, ⟨251, "DU/2004/880"⟩, ⟨252, "DU/2004/880"⟩, ⟨253, "DU/2004/880"⟩, ⟨254, "DU/2004/880"⟩, ⟨257, "DU/1995/78"⟩, ⟨258, "DU/2004/880"⟩, ⟨283, "DU/2014/40"⟩, ⟨286, "DU/1997/741"⟩, ⟨310, "DU/2009/1240"⟩, ⟨327, "DU/1964/93"⟩, ⟨332, "DU/2017/1566"⟩, ⟨333, "DU/2017/1566"⟩, ⟨335, "DU/2017/1566"⟩, ⟨343, "DU/2017/1566"⟩, ⟨344, "DU/2017/1566"⟩, ⟨345, "DU/1964/93"⟩, ⟨347, "DU/1997/741"⟩, ⟨350, "DU/2022/655"⟩, ⟨359, "DU/2003/717"⟩, ⟨362, "DU/2005/565"⟩, ⟨367, "DU/2005/565"⟩, ⟨379, "DU/2004/880"⟩, ⟨380, "DU/2017/1566"⟩, ⟨392, "DU/1994/414"⟩, ⟨399, "DU/1997/741"⟩, ⟨399, "DU/2025/1080"⟩, ⟨400, "DU/2001/627"⟩, ⟨403, "DU/2010/618"⟩, ⟨404, "DU/2022/655"⟩, ⟨409, "DU/2003/717"⟩, ⟨410, "DU/2025/1080"⟩, ⟨410, "DU/2001/627"⟩, ⟨411, "DU/1989/163"⟩, ⟨413, "DU/1994/414"⟩, ⟨413, "DU/2022/655"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2025_1080
