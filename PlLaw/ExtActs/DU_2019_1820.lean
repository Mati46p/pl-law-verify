import PlLaw.Ext

/-! DU/2019/1820: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2019_1820
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1981/101" => .obowiazujacy
  | "DU/1991/179" => .obowiazujacy
  | "DU/1992/450" => .obowiazujacy
  | "DU/1994/535" => .obowiazujacy
  | "DU/1997/152" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/555" => .obowiazujacy
  | "DU/1997/593" => .obowiazujacy
  | "DU/2001/1198" => .obowiazujacy
  | "DU/2001/763" => .obowiazujacy
  | "DU/2004/593" => .obowiazujacy
  | "DU/2005/1398" => .obowiazujacy
  | "DU/2006/1592" => .obowiazujacy
  | "DU/2009/417" => .obowiazujacy
  | "DU/2011/1039" => .obowiazujacy
  | "DU/2016/862" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2022/1700" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨2, "DU/1997/553"⟩, ⟨9, "DU/2016/862"⟩, ⟨17, "DU/1997/553"⟩, ⟨28, "DU/1997/152"⟩, ⟨29, "DU/2009/417"⟩, ⟨30, "DU/2011/1039"⟩, ⟨31, "DU/1991/179"⟩, ⟨32, "DU/1994/535"⟩, ⟨33, "DU/2001/763"⟩, ⟨34, "DU/2004/593"⟩, ⟨36, "DU/2009/417"⟩, ⟨37, "DU/1997/593"⟩, ⟨57, "DU/2001/1198"⟩, ⟨72, "DU/1974/141"⟩, ⟨79, "DU/2018/1668"⟩, ⟨81, "DU/1992/450"⟩, ⟨82, "DU/2006/1592"⟩, ⟨84, "DU/1981/101"⟩, ⟨89, "DU/2006/1592"⟩, ⟨130, "DU/1981/101"⟩, ⟨187, "DU/1997/555"⟩, ⟨196, "DU/1997/555"⟩, ⟨197, "DU/1997/555"⟩, ⟨198, "DU/2022/1700"⟩, ⟨208, "DU/1997/553"⟩, ⟨245, "DU/1997/553"⟩, ⟨284, "DU/1997/553"⟩, ⟨345, "DU/1964/296"⟩, ⟨346, "DU/1964/296"⟩, ⟨347, "DU/1964/296"⟩, ⟨348, "DU/2005/1398"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2019_1820
