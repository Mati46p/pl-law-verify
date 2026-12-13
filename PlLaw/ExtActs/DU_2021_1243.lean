import PlLaw.Ext

/-! DU/2021/1243: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2021_1243
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/350" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1995/654" => .obowiazujacy
  | "DU/1998/930" => .obowiazujacy
  | "DU/2001/733" => .obowiazujacy
  | "DU/2002/1922" => .obowiazujacy
  | "DU/2003/873" => .obowiazujacy
  | "DU/2004/535" => .obowiazujacy
  | "DU/2008/1459" => .obowiazujacy
  | "DU/2018/1540" => .obowiazujacy
  | "DU/2019/1454" => .uchylony
  | "DU/2019/2195" => .uchylony
  | "DU/2020/1057" => .uchylony
  | "DU/2020/1406" => .uchylony
  | "DU/2020/1905" => .uchylony
  | "DU/2020/2123" => .obowiazujacy
  | "DU/2020/2320" => .obowiazujacy
  | "DU/2020/551" => .uchylony
  | "DU/2020/611" => .uchylony
  | "DU/2021/1038" => .obowiazujacy
  | "DU/2021/11" => .obowiazujacy
  | "DU/2021/1128" => .uchylony
  | "DU/2021/1163" => .obowiazujacy
  | "DU/2021/1177" => .obowiazujacy
  | "DU/2021/223" => .obowiazujacy
  | "DU/2021/255" => .obowiazujacy
  | "DU/2021/685" => .uchylony
  | "DU/2021/694" => .obowiazujacy
  | "DU/2021/802" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2021/11"⟩, ⟨0, "DU/2021/1177"⟩, ⟨0, "DU/1995/654"⟩, ⟨8, "DU/2021/1163"⟩, ⟨8, "DU/1991/350"⟩, ⟨9, "DU/1992/86"⟩, ⟨12, "DU/2020/2123"⟩, ⟨12, "DU/2020/2320"⟩, ⟨12, "DU/2021/255"⟩, ⟨12, "DU/2021/1163"⟩, ⟨12, "DU/1998/930"⟩, ⟨13, "DU/2021/11"⟩, ⟨13, "DU/2001/733"⟩, ⟨14, "DU/2002/1922"⟩, ⟨15, "DU/2021/1038"⟩, ⟨15, "DU/2003/873"⟩, ⟨16, "DU/2021/694"⟩, ⟨16, "DU/2021/802"⟩, ⟨16, "DU/2021/1163"⟩, ⟨16, "DU/2004/535"⟩, ⟨17, "DU/2008/1459"⟩, ⟨18, "DU/2021/11"⟩, ⟨18, "DU/2021/223"⟩, ⟨18, "DU/2018/1540"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2019/2195"⟩, ⟨8, "DU/2021/1128"⟩, ⟨9, "DU/2020/1406"⟩, ⟨12, "DU/2020/1905"⟩, ⟨13, "DU/2020/611"⟩, ⟨14, "DU/2019/1454"⟩, ⟨15, "DU/2020/1057"⟩, ⟨16, "DU/2021/685"⟩, ⟨18, "DU/2020/551"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2021_1243
