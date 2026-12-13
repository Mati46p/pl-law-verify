import PlLaw.Ext

/-! DU/2020/288: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2020_288
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1994/83" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2001/1070" => .obowiazujacy
  | "DU/2001/1402" => .obowiazujacy
  | "DU/2001/508" => .obowiazujacy
  | "DU/2001/509" => .obowiazujacy
  | "DU/2003/1300" => .obowiazujacy
  | "DU/2005/1398" => .obowiazujacy
  | "DU/2012/855" => .obowiazujacy
  | "DU/2018/398" => .obowiazujacy
  | "DU/2018/432" => .uchylony
  | "DU/2018/650" => .obowiazujacy
  | "DU/2018/770" => .obowiazujacy
  | "DU/2018/771" => .obowiazujacy
  | "DU/2019/1214" => .obowiazujacy
  | "DU/2019/1231" => .uchylony
  | "DU/2019/1460" => .uchylony
  | "DU/2019/1655" => .obowiazujacy
  | "DU/2019/1798" => .obowiazujacy
  | "DU/2019/1802" => .obowiazujacy
  | "DU/2019/1861" => .uchylony
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2019/2020" => .obowiazujacy
  | "DU/2019/2070" => .obowiazujacy
  | "DU/2019/2134" => .uchylony
  | "DU/2019/2217" => .obowiazujacy
  | "DU/2019/2309" => .obowiazujacy
  | "DU/2019/2355" => .obowiazujacy
  | "DU/2019/2357" => .uchylony
  | "DU/2019/2363" => .uchylony
  | "DU/2019/2412" => .uchylony
  | "DU/2019/505" => .uchylony
  | "DU/2019/52" => .uchylony
  | "DU/2019/55" => .obowiazujacy
  | "DU/2019/785" => .uchylony
  | "DU/2020/121" => .uchylony
  | "DU/2020/284" => .obowiazujacy
  | "DU/2020/286" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1964/296"⟩, ⟨13, "DU/1994/83"⟩, ⟨14, "DU/2020/284"⟩, ⟨14, "DU/1997/939"⟩, ⟨15, "DU/2001/508"⟩, ⟨25, "DU/2019/1543"⟩, ⟨25, "DU/2019/1655"⟩, ⟨25, "DU/2019/1798"⟩, ⟨25, "DU/2019/2217"⟩, ⟨25, "DU/2000/1037"⟩, ⟨33, "DU/2001/509"⟩, ⟨36, "DU/2001/1070"⟩, ⟨42, "DU/2001/1402"⟩, ⟨45, "DU/2003/1300"⟩, ⟨48, "DU/2005/1398"⟩, ⟨51, "DU/2012/855"⟩, ⟨52, "DU/2018/398"⟩, ⟨52, "DU/2018/650"⟩, ⟨52, "DU/2019/55"⟩, ⟨52, "DU/2019/1214"⟩, ⟨52, "DU/2019/2355"⟩, ⟨57, "DU/2018/770"⟩, ⟨60, "DU/2018/771"⟩, ⟨69, "DU/2019/1655"⟩, ⟨69, "DU/2019/2020"⟩, ⟨69, "DU/2019/2217"⟩, ⟨88, "DU/2019/1798"⟩, ⟨101, "DU/2019/1802"⟩, ⟨102, "DU/2019/2019"⟩, ⟨103, "DU/2019/2070"⟩, ⟨104, "DU/2019/2217"⟩, ⟨105, "DU/2019/2309"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2019/1460"⟩, ⟨13, "DU/2019/1231"⟩, ⟨14, "DU/2019/2357"⟩, ⟨15, "DU/2020/286"⟩, ⟨25, "DU/2019/505"⟩, ⟨33, "DU/2019/1861"⟩, ⟨36, "DU/2019/52"⟩, ⟨42, "DU/2019/2134"⟩, ⟨45, "DU/2018/432"⟩, ⟨48, "DU/2019/785"⟩, ⟨51, "DU/2019/2412"⟩, ⟨57, "DU/2019/2363"⟩, ⟨60, "DU/2020/121"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2020_288
