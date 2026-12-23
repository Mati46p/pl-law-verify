import PlLaw.Ext

/-! DU/2019/37: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2019_37
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1989/104" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1997/604" => .obowiazujacy
  | "DU/2000/985" => .obowiazujacy
  | "DU/2003/507" => .obowiazujacy
  | "DU/2003/873" => .obowiazujacy
  | "DU/2011/112" => .obowiazujacy
  | "DU/2015/318" => .uchylony
  | "DU/2016/400" => .uchylony
  | "DU/2017/210" => .uchylony
  | "DU/2017/850" => .obowiazujacy
  | "DU/2018/1000" => .obowiazujacy
  | "DU/2018/1036" => .uchylony
  | "DU/2018/1349" => .obowiazujacy
  | "DU/2018/1360" => .uchylony
  | "DU/2018/1579" => .obowiazujacy
  | "DU/2018/450" => .uchylony
  | "DU/2018/580" => .uchylony
  | "DU/2018/650" => .obowiazujacy
  | "DU/2018/723" => .obowiazujacy
  | "DU/2018/754" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨8, "DU/1997/604"⟩, ⟨9, "DU/2018/723"⟩, ⟨9, "DU/1989/104"⟩, ⟨12, "DU/1997/604"⟩, ⟨16, "DU/1997/604"⟩, ⟨17, "DU/2018/1000"⟩, ⟨17, "DU/2018/1349"⟩, ⟨17, "DU/2011/112"⟩, ⟨18, "DU/2017/850"⟩, ⟨18, "DU/2018/1349"⟩, ⟨18, "DU/2018/1579"⟩, ⟨18, "DU/2000/985"⟩, ⟨18, "DU/2003/507"⟩, ⟨29, "DU/1964/296"⟩, ⟨55, "DU/1989/104"⟩, ⟨56, "DU/2011/112"⟩, ⟨57, "DU/2000/985"⟩, ⟨100, "DU/1964/296"⟩, ⟨128, "DU/1992/86"⟩, ⟨129, "DU/2018/650"⟩, ⟨129, "DU/2018/723"⟩, ⟨129, "DU/2018/1365"⟩, ⟨129, "DU/2003/873"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨8, "DU/2018/580"⟩, ⟨9, "DU/2017/210"⟩, ⟨17, "DU/2018/754"⟩, ⟨18, "DU/2016/400"⟩, ⟨18, "DU/2015/318"⟩, ⟨29, "DU/2018/1360"⟩, ⟨128, "DU/2018/1036"⟩, ⟨129, "DU/2018/450"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2019_37
