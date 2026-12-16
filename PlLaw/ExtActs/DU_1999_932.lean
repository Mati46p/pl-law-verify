import PlLaw.Ext

/-! DU/1999/932: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1999_932
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1967/220" => .uchylony
  | "DU/1991/512" => .uchylony
  | "DU/1992/86" => .obowiazujacy
  | "DU/1995/2" => .uchylony
  | "DU/1997/926" => .obowiazujacy
  | "DU/1999/903" => .uchylony
  | "DU/1999/932" => .obowiazujacy
  | "DU/2000/1250" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2000/959" => .obowiazujacy
  | "DU/2002/1287" => .obowiazujacy
  | "DU/2003/844" => .obowiazujacy
  | "DU/2004/177" => .uchylony
  | "DU/2013/716" => .uchylony
  | "DU/2015/1322" => .obowiazujacy
  | "DU/2017/2011" => .uchylony
  | "DU/2017/2042" => .uchylony
  | "DU/2018/1969" => .uchylony
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2019/1541" => .uchylony
  | "DU/2019/1843" => .uchylony
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2019/2020" => .obowiazujacy
  | "DU/2020/1086" => .obowiazujacy
  | "DU/2020/1325" => .uchylony
  | "DU/2020/1406" => .uchylony
  | "DU/2020/1423" => .obowiazujacy
  | "DU/2020/1492" => .obowiazujacy
  | "DU/2020/1517" => .obowiazujacy
  | "DU/2020/1565" => .obowiazujacy
  | "DU/2020/231" => .uchylony
  | "DU/2020/284" => .obowiazujacy
  | "DU/2020/288" => .obowiazujacy
  | "DU/2020/374" => .obowiazujacy
  | "DU/2020/509" => .uchylony
  | "DU/2020/815" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/1999/932"⟩, ⟨1, "DU/2019/2020"⟩, ⟨2, "DU/2020/284"⟩, ⟨4, "DU/2019/2020"⟩, ⟨5, "DU/2020/284"⟩, ⟨14, "DU/2000/1250"⟩, ⟨25, "DU/2000/1250"⟩, ⟨29, "DU/2003/844"⟩, ⟨36, "DU/2020/284"⟩, ⟨36, "DU/2002/1287"⟩, ⟨41, "DU/2019/2020"⟩, ⟨41, "DU/2020/374"⟩, ⟨44, "DU/2000/959"⟩, ⟨92, "DU/2020/1423"⟩, ⟨92, "DU/1997/926"⟩, ⟨109, "DU/2020/1492"⟩, ⟨109, "DU/2020/1565"⟩, ⟨109, "DU/1992/86"⟩, ⟨150, "DU/2020/284"⟩, ⟨150, "DU/2015/1322"⟩, ⟨152, "DU/2020/1086"⟩, ⟨153, "DU/2019/2019"⟩, ⟨153, "DU/2020/288"⟩, ⟨153, "DU/2020/1492"⟩, ⟨153, "DU/2020/1517"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2017/2011"⟩, ⟨14, "DU/2020/509"⟩, ⟨29, "DU/2018/1969"⟩, ⟨36, "DU/2017/2042"⟩, ⟨41, "DU/2019/1541"⟩, ⟨41, "DU/1967/220"⟩, ⟨44, "DU/2020/815"⟩, ⟨45, "DU/2013/716"⟩, ⟨45, "DU/1999/903"⟩, ⟨92, "DU/2020/1325"⟩, ⟨109, "DU/2020/1406"⟩, ⟨139, "DU/1995/2"⟩, ⟨145, "DU/1991/512"⟩, ⟨150, "DU/2020/231"⟩, ⟨152, "DU/2019/1843"⟩, ⟨152, "DU/2004/177"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1999_932
