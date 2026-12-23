import PlLaw.Ext

/-! DU/1998/930: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1998_930
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/1985/60" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1995/702" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/2003/873" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2004/593" => .obowiazujacy
  | "DU/2006/1353" => .obowiazujacy
  | "DU/2008/1570" => .obowiazujacy
  | "DU/2008/894" => .obowiazujacy
  | "DU/2011/887" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2013/403" => .obowiazujacy
  | "DU/2015/978" => .obowiazujacy
  | "DU/2016/1206" => .obowiazujacy
  | "DU/2017/2184" => .obowiazujacy
  | "DU/2017/59" => .obowiazujacy
  | "DU/2018/1629" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2018/647" => .obowiazujacy
  | "DU/2020/374" => .obowiazujacy
  | "DU/2020/568" => .obowiazujacy
  | "DU/2022/2014" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨2, "DU/1991/350"⟩, ⟨9, "DU/1995/702"⟩, ⟨40, "DU/2018/1629"⟩, ⟨43, "DU/1997/926"⟩, ⟨44, "DU/2013/403"⟩, ⟨60, "DU/2006/1353"⟩, ⟨61, "DU/2016/1206"⟩, ⟨86, "DU/1995/702"⟩, ⟨116, "DU/2018/647"⟩, ⟨126, "DU/2004/2135"⟩, ⟨142, "DU/2015/978"⟩, ⟨284, "DU/2006/1353"⟩, ⟨295, "DU/1995/702"⟩, ⟨360, "DU/1995/702"⟩, ⟨377, "DU/2004/2135"⟩, ⟨387, "DU/2003/873"⟩, ⟨390, "DU/2012/1529"⟩, ⟨392, "DU/2003/873"⟩, ⟨398, "DU/2003/873"⟩, ⟨399, "DU/2003/873"⟩, ⟨400, "DU/2003/873"⟩, ⟨499, "DU/1974/141"⟩, ⟨515, "DU/2004/2135"⟩, ⟨518, "DU/1995/702"⟩, ⟨624, "DU/2008/894"⟩, ⟨628, "DU/1985/60"⟩, ⟨635, "DU/1985/60"⟩, ⟨636, "DU/1985/60"⟩, ⟨637, "DU/1985/60"⟩, ⟨638, "DU/2022/2014"⟩, ⟨640, "DU/2020/374"⟩, ⟨644, "DU/2004/593"⟩, ⟨645, "DU/2020/568"⟩, ⟨675, "DU/2003/873"⟩, ⟨675, "DU/2017/2184"⟩, ⟨677, "DU/2017/59"⟩, ⟨678, "DU/2018/1668"⟩, ⟨679, "DU/2011/887"⟩, ⟨692, "DU/2008/1570"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1998_930
