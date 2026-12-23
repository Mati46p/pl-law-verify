import PlLaw.Ext

/-! DU/2006/1844: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2006_1844
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1990/95" => .obowiazujacy
  | "DU/1994/83" => .obowiazujacy
  | "DU/1995/654" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/1998/578" => .obowiazujacy
  | "DU/2001/733" => .obowiazujacy
  | "DU/2001/734" => .obowiazujacy
  | "DU/2002/1922" => .obowiazujacy
  | "DU/2003/873" => .obowiazujacy
  | "DU/2004/593" => .obowiazujacy
  | "DU/2005/1539" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2006/1658" => .obowiazujacy
  | "DU/2008/1459" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2014/1200" => .obowiazujacy
  | "DU/2015/1777" => .obowiazujacy
  | "DU/2015/478" => .obowiazujacy
  | "DU/2016/1860" => .obowiazujacy
  | "DU/2018/1540" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2021/11" => .obowiazujacy
  | "DU/2021/223" => .obowiazujacy
  | "DU/2023/28" => .obowiazujacy
  | "DU/2026/986" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨14, "DU/2004/593"⟩, ⟨15, "DU/2004/593"⟩, ⟨16, "DU/2004/593"⟩, ⟨17, "DU/2001/733"⟩, ⟨34, "DU/2003/873"⟩, ⟨35, "DU/2003/873"⟩, ⟨38, "DU/1995/654"⟩, ⟨38, "DU/2021/11"⟩, ⟨40, "DU/1995/654"⟩, ⟨41, "DU/2001/733"⟩, ⟨42, "DU/2005/1539"⟩, ⟨43, "DU/2001/733"⟩, ⟨44, "DU/1995/654"⟩, ⟨45, "DU/1990/95"⟩, ⟨45, "DU/1998/578"⟩, ⟨46, "DU/1990/95"⟩, ⟨50, "DU/2015/478"⟩, ⟨61, "DU/2005/1539"⟩, ⟨63, "DU/2008/1459"⟩, ⟨65, "DU/2003/873"⟩, ⟨66, "DU/2003/873"⟩, ⟨67, "DU/2003/873"⟩, ⟨68, "DU/2003/873"⟩, ⟨69, "DU/2003/873"⟩, ⟨70, "DU/2004/593"⟩, ⟨72, "DU/2003/873"⟩, ⟨73, "DU/2003/873"⟩, ⟨93, "DU/1995/654"⟩, ⟨94, "DU/1995/654"⟩, ⟨99, "DU/1995/654"⟩, ⟨110, "DU/1997/741"⟩, ⟨115, "DU/1997/741"⟩, ⟨119, "DU/1995/654"⟩, ⟨121, "DU/1995/654"⟩, ⟨130, "DU/2026/986"⟩, ⟨134, "DU/1995/654"⟩, ⟨137, "DU/2018/1540"⟩, ⟨138, "DU/2021/223"⟩, ⟨139, "DU/2023/28"⟩, ⟨142, "DU/2021/223"⟩, ⟨143, "DU/1990/95"⟩, ⟨152, "DU/2003/873"⟩, ⟨159, "DU/2003/873"⟩, ⟨169, "DU/2009/1240"⟩, ⟨171, "DU/2008/1459"⟩, ⟨172, "DU/2008/1459"⟩, ⟨173, "DU/2018/1668"⟩, ⟨194, "DU/1995/654"⟩, ⟨198, "DU/2001/734"⟩, ⟨204, "DU/1995/654"⟩, ⟨210, "DU/2001/733"⟩, ⟨215, "DU/2001/733"⟩, ⟨216, "DU/2001/733"⟩, ⟨217, "DU/2001/733"⟩, ⟨221, "DU/2001/733"⟩, ⟨226, "DU/1995/654"⟩, ⟨227, "DU/2001/733"⟩, ⟨230, "DU/2019/2019"⟩, ⟨237, "DU/1994/83"⟩, ⟨251, "DU/2005/565"⟩, ⟨252, "DU/2005/565"⟩, ⟨270, "DU/2002/1922"⟩, ⟨320, "DU/1995/654"⟩, ⟨321, "DU/1995/654"⟩, ⟨322, "DU/1995/654"⟩, ⟨330, "DU/2015/1777"⟩, ⟨330, "DU/2016/1860"⟩, ⟨336, "DU/2018/1540"⟩, ⟨337, "DU/2021/223"⟩, ⟨338, "DU/2023/28"⟩, ⟨348, "DU/2008/1459"⟩, ⟨356, "DU/2015/478"⟩, ⟨381, "DU/1997/741"⟩, ⟨384, "DU/1997/741"⟩, ⟨413, "DU/1995/654"⟩, ⟨431, "DU/1995/654"⟩, ⟨438, "DU/2014/1200"⟩, ⟨459, "DU/1997/741"⟩, ⟨465, "DU/1997/741"⟩, ⟨482, "DU/1995/654"⟩, ⟨485, "DU/2008/1459"⟩, ⟨530, "DU/1995/654"⟩, ⟨541, "DU/2006/1658"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2006_1844
