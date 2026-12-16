import PlLaw.Ext

/-! DU/2005/684: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2005_684
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1974/230" => .uchylony
  | "DU/1980/6" => .uchylony
  | "DU/1985/170" => .uchylony
  | "DU/1991/408" => .uchylony
  | "DU/1994/196" => .uchylony
  | "DU/1995/2" => .uchylony
  | "DU/1997/484" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2002/1287" => .obowiazujacy
  | "DU/2002/1679" => .obowiazujacy
  | "DU/2002/1800" => .obowiazujacy
  | "DU/2004/1291" => .obowiazujacy
  | "DU/2004/2407" => .obowiazujacy
  | "DU/2005/1314" => .obowiazujacy
  | "DU/2005/684" => .obowiazujacy
  | "DU/2006/971" => .obowiazujacy
  | "DU/2007/89" => .uchylony
  | "DU/2008/993" => .uchylony
  | "DU/2009/1323" => .uchylony
  | "DU/2009/1664" => .obowiazujacy
  | "DU/2009/545" => .obowiazujacy
  | "DU/2011/1378" => .obowiazujacy
  | "DU/2015/1854" => .obowiazujacy
  | "DU/2015/238" => .obowiazujacy
  | "DU/2016/1808" => .uchylony
  | "DU/2016/1948" => .obowiazujacy
  | "DU/2016/2260" => .obowiazujacy
  | "DU/2017/1089" => .obowiazujacy
  | "DU/2017/1257" => .uchylony
  | "DU/2017/1428" => .obowiazujacy
  | "DU/2017/1523" => .uchylony
  | "DU/2017/1537" => .obowiazujacy
  | "DU/2017/1926" => .obowiazujacy
  | "DU/2017/201" => .uchylony
  | "DU/2017/2022" => .uchylony
  | "DU/2017/2042" => .uchylony
  | "DU/2017/379" => .obowiazujacy
  | "DU/2017/519" => .uchylony
  | "DU/2017/648" => .obowiazujacy
  | "DU/2017/768" => .obowiazujacy
  | "DU/2017/935" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2005/684"⟩, ⟨0, "DU/2000/718"⟩, ⟨1, "DU/2006/971"⟩, ⟨2, "DU/2007/1104"⟩, ⟨3, "DU/2008/1181"⟩, ⟨4, "DU/2009/545"⟩, ⟨5, "DU/2009/1664"⟩, ⟨6, "DU/2011/1378"⟩, ⟨7, "DU/2015/238"⟩, ⟨8, "DU/2015/1854"⟩, ⟨9, "DU/2016/1948"⟩, ⟨9, "DU/2017/379"⟩, ⟨9, "DU/2017/1926"⟩, ⟨10, "DU/2016/2260"⟩, ⟨12, "DU/2005/684"⟩, ⟨13, "DU/2006/971"⟩, ⟨14, "DU/2007/1104"⟩, ⟨15, "DU/2008/1181"⟩, ⟨16, "DU/2009/545"⟩, ⟨17, "DU/2009/1664"⟩, ⟨18, "DU/2011/1378"⟩, ⟨19, "DU/2015/238"⟩, ⟨20, "DU/2015/1854"⟩, ⟨21, "DU/2016/1948"⟩, ⟨21, "DU/2017/379"⟩, ⟨21, "DU/2017/1926"⟩, ⟨22, "DU/2016/2260"⟩, ⟨53, "DU/2002/1287"⟩, ⟨54, "DU/2002/1800"⟩, ⟨62, "DU/2001/627"⟩, ⟨93, "DU/1960/168"⟩, ⟨121, "DU/1964/296"⟩, ⟨134, "DU/1960/168"⟩, ⟨136, "DU/2017/648"⟩, ⟨136, "DU/2017/768"⟩, ⟨136, "DU/2017/935"⟩, ⟨136, "DU/2017/1428"⟩, ⟨136, "DU/2017/1537"⟩, ⟨136, "DU/1997/926"⟩, ⟨195, "DU/2016/1948"⟩, ⟨195, "DU/2004/1291"⟩, ⟨265, "DU/1997/484"⟩, ⟨329, "DU/2002/1679"⟩, ⟨329, "DU/2004/2407"⟩, ⟨329, "DU/2005/1314"⟩, ⟨373, "DU/2002/1679"⟩, ⟨373, "DU/2004/2407"⟩, ⟨373, "DU/2005/1314"⟩, ⟨420, "DU/2015/238"⟩, ⟨420, "DU/2017/1089"⟩, ⟨420, "DU/2017/1199"⟩, ⟨420, "DU/1997/484"⟩, ⟨426, "DU/1997/484"⟩, ⟨437, "DU/2004/1291"⟩, ⟨458, "DU/2002/1679"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2017/1523"⟩, ⟨30, "DU/2007/89"⟩, ⟨30, "DU/1991/408"⟩, ⟨37, "DU/1991/408"⟩, ⟨38, "DU/2008/993"⟩, ⟨38, "DU/2009/1323"⟩, ⟨38, "DU/1985/170"⟩, ⟨45, "DU/1995/2"⟩, ⟨51, "DU/1995/2"⟩, ⟨53, "DU/2017/2042"⟩, ⟨61, "DU/1994/196"⟩, ⟨61, "DU/1980/6"⟩, ⟨62, "DU/2017/519"⟩, ⟨63, "DU/1974/230"⟩, ⟨71, "DU/1995/2"⟩, ⟨93, "DU/2017/1257"⟩, ⟨126, "DU/1995/2"⟩, ⟨130, "DU/1995/2"⟩, ⟨136, "DU/2017/201"⟩, ⟨158, "DU/1995/2"⟩, ⟨167, "DU/1995/2"⟩, ⟨172, "DU/1995/2"⟩, ⟨195, "DU/2016/1808"⟩, ⟨198, "DU/1995/2"⟩, ⟨203, "DU/1995/2"⟩, ⟨208, "DU/1995/2"⟩, ⟨265, "DU/2017/2022"⟩, ⟨277, "DU/1995/2"⟩, ⟨279, "DU/1995/2"⟩, ⟨283, "DU/1995/2"⟩, ⟨288, "DU/1995/2"⟩, ⟨423, "DU/1995/2"⟩, ⟨444, "DU/1995/2"⟩, ⟨448, "DU/1995/2"⟩, ⟨460, "DU/1995/2"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2005_684
