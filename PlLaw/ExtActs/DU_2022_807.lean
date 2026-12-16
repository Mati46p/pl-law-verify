import PlLaw.Ext

/-! DU/2022/807: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2022_807
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1995/654" => .obowiazujacy
  | "DU/1996/561" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/769" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2000/1158" => .obowiazujacy
  | "DU/2003/535" => .obowiazujacy
  | "DU/2004/1291" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2008/1505" => .obowiazujacy
  | "DU/2010/616" => .obowiazujacy
  | "DU/2016/2259" => .obowiazujacy
  | "DU/2016/2261" => .obowiazujacy
  | "DU/2017/1529" => .obowiazujacy
  | "DU/2018/1089" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2019/229" => .uchylony
  | "DU/2021/11" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2000/1037"⟩, ⟨74, "DU/1964/296"⟩, ⟨75, "DU/1995/654"⟩, ⟨78, "DU/1996/561"⟩, ⟨79, "DU/1997/769"⟩, ⟨80, "DU/1997/943"⟩, ⟨84, "DU/2017/1529"⟩, ⟨86, "DU/2000/1158"⟩, ⟨93, "DU/2003/535"⟩, ⟨94, "DU/2004/1291"⟩, ⟨95, "DU/2004/2135"⟩, ⟨98, "DU/1991/350"⟩, ⟨99, "DU/2010/616"⟩, ⟨104, "DU/2016/2261"⟩, ⟨105, "DU/2016/2259"⟩, ⟨108, "DU/2017/1529"⟩, ⟨117, "DU/2018/1089"⟩, ⟨118, "DU/2018/1668"⟩, ⟨124, "DU/2021/11"⟩, ⟨125, "DU/1997/553"⟩, ⟨140, "DU/1974/141"⟩, ⟨141, "DU/2008/1505"⟩, ⟨174, "DU/1991/350"⟩, ⟨175, "DU/1991/350"⟩, ⟨178, "DU/1964/296"⟩, ⟨178, "DU/1997/769"⟩, ⟨178, "DU/2003/535"⟩, ⟨178, "DU/2010/616"⟩, ⟨178, "DU/2017/1529"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨121, "DU/2019/229"⟩, ⟨178, "DU/2019/229"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2022_807
