
{}
  :about "|Machine-generated snapshot. Do not edit directly — changes will be overwritten. Use `calcit query` to inspect and `calcit edit`/`calcit tree` to modify. Run `calcit docs agents --contract` before mutations; use `--full` for first orientation or changed contract digest. Manual edits must follow format and schema conventions, then run `calcit edit format`."
  :package |quaternion
  :entries $ {}
    :default $ {} (:description |) (:init-fn 'quaternion.test/main!) (:mode :native) (:reload-fn 'quaternion.test/reload!) (:target :native)
      :feature-policy $ {}
      :modules $ []
      :type-slots $ {}
    :test $ {}
      :description "|Deliberate assertion-failure exit-status probe only"
      :init-fn 'quaternion.test/assertion-failure-probe!
      :mode :native
      :reload-fn 'quaternion.test/assertion-failure-probe!
      :target :native
      :feature-policy $ {}
      :modules $ []
      :type-slots $ {}
  :files $ {}
    'quaternion.complex $ %{} 'FileEntry
      :defs $ {}
        '&c* $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn &c* (a b)
            match a $
              :complex x0 y0
              match b $
                :complex x1 y1
                complex
                  &- (&* x0 x1) (&* y0 y1)
                  &+ (&* x0 y1) (&* x1 y0)
          :examples $ []
          :schema $ quote $ Fn Complex Complex (-> Complex)
        '&c+ $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn &c+ (a b)
            match a $
              :complex x0 y0
              match b $
                :complex x1 y1
                complex (&+ x0 x1) (&+ y0 y1)
          :examples $ []
          :schema $ quote $ Fn Complex Complex (-> Complex)
        '&c- $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn &c- (a b)
            match a $
              :complex x0 y0
              match b $
                :complex x1 y1
                complex (&- x0 x1) (&- y0 y1)
          :examples $ []
          :schema $ quote $ Fn Complex Complex (-> Complex)
        'Complex $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defenum Complex (:complex Number Number)
          :examples $ []
          :schema $ quote EnumDef
        'c* $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defmacro c* (& xs)
            if (.empty? xs)
              quasiquote $ quaternion.complex/complex 1 0
              .foldl (.rest xs)
                .unwrap $ .first xs
                fn (acc x)
                  quasiquote $ quaternion.complex/&c* ~acc ~x
          :examples $ []
          :schema $ quote $ Macro (& Syntax)
            -> $ Expr Complex
          :tests $ [] $ %{} 'TestEntry (:name |complex-arithmetic)
            :code $ quote $ do
              assert= (complex 2 -3)
                c-conjugate $ complex 2 3
              assert= (complex 9 12)
                c+ (complex 1 2) (complex 3 4) (complex 5 6)
              assert= (complex -7 22)
                c* (complex 2 3) (complex 4 5)
              assert= (complex -85 20)
                c* (complex 1 2) (complex 3 4) (complex 5 6)
              assert= (complex 3 6)
                c-scale (complex 1 2) 3
        'c+ $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defmacro c+ (x & xs)
            .foldl xs x $ fn (acc y)
              quasiquote $ quaternion.complex/&c+ ~acc ~y
          :examples $ []
          :schema $ quote $ Macro Syntax (& Syntax)
            -> $ Expr Complex
        'c-conjugate $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn c-conjugate (a)
            match a $
              :complex x y
              complex x $ &- 0 y
          :examples $ []
          :schema $ quote $ Fn Complex (-> Complex)
        'c-length $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn c-length (v)
            match v $
              :complex x y
              sqrt $ &+ (&* x x) (&* y y)
          :examples $ []
          :schema $ quote $ Fn Complex (-> Number)
        'c-length2 $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn c-length2 (v)
            match v $
              :complex x y
              &+ (&* x x) (&* y y)
          :examples $ []
          :schema $ quote $ Fn Complex (-> Number)
        'c-scale $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn c-scale (v n)
            match v $
              :complex x y
              complex (&* n x) (&* n y)
          :examples $ []
          :schema $ quote $ Fn Complex Number (-> Complex)
        'complex $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn complex (x y) (Complex :complex x y)
          :examples $ []
          :schema $ quote $ Fn Number Number (-> Complex)
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns quaternion.complex
    'quaternion.core $ %{} 'FileEntry
      :defs $ {}
        '&q* $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn &q* (a b)
            match a $
              :quaternion w1 x1 y1 z1
              match b $
                :quaternion w2 x2 y2 z2
                quaternion
                  -> (&* w1 w2)
                    &- $ &* x1 x2
                    &- $ &* y1 y2
                    &- $ &* z1 z2
                  -> (&* w1 x2)
                    &+ $ &* x1 w2
                    &+ $ &* y1 z2
                    &- $ &* z1 y2
                  -> (&* w1 y2)
                    &- $ &* x1 z2
                    &+ $ &* y1 w2
                    &+ $ &* z1 x2
                  -> (&* w1 z2)
                    &+ $ &* x1 y2
                    &- $ &* y1 x2
                    &+ $ &* z1 w2
          :examples $ []
          :schema $ quote $ Fn Quaternion Quaternion (-> Quaternion)
        '&q+ $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn &q+ (a b)
            match a $
              :quaternion w x y z
              match b $
                :quaternion w1 x1 y1 z1
                quaternion (&+ w w1) (&+ x x1) (&+ y y1) (&+ z z1)
          :examples $ []
          :schema $ quote $ Fn Quaternion Quaternion (-> Quaternion)
        '&q- $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn &q- (a b)
            match a $
              :quaternion w x y z
              match b $
                :quaternion w1 x1 y1 z1
                quaternion (&- w w1) (&- x x1) (&- y y1) (&- z z1)
          :examples $ []
          :schema $ quote $ Fn Quaternion Quaternion (-> Quaternion)
        'Quaternion $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defenum Quaternion (:quaternion Number Number Number Number)
          :examples $ []
          :schema $ quote EnumDef
        'q+ $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defmacro q+ (& xs)
            if (.empty? xs)
              quasiquote $ quaternion.core/quaternion 0 0 0 0
              .foldl (.rest xs)
                .unwrap $ .first xs
                fn (acc y)
                  quasiquote $ quaternion.core/&q+ ~acc ~y
          :examples $ []
          :schema $ quote $ Macro (& Syntax)
            -> $ Expr Quaternion
          :tests $ [] $ %{} 'TestEntry (:name |quaternion-arithmetic)
            :code $ quote $ do
              assert= (quaternion 4 6 8 10)
                q+ (quaternion 0 1 2 3) (quaternion 4 5 6 7)
              assert= (quaternion 6 6 6 6)
                q+ (quaternion 1 1 1 1) (quaternion 2 2 2 2) (quaternion 3 3 3 3)
              assert= (quaternion -60 12 30 24)
                &q* (quaternion 1 2 3 4) (quaternion 5 6 7 8)
              assert= (quaternion 0 6 8 10)
                q-from-v3 $ v3 6 8 10
        'q- $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defmacro q- (x & xs)
            .foldl xs x $ fn (acc y)
              quasiquote $ quaternion.core/&q- ~acc ~y
          :examples $ []
          :schema $ quote $ Macro Syntax (& Syntax)
            -> $ Expr Quaternion
        'q-conjugate $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn q-conjugate (a)
            match a $
              :quaternion w x y z
              quaternion w (&- 0 x) (&- 0 y) (&- 0 z)
          :examples $ []
          :schema $ quote $ Fn Quaternion (-> Quaternion)
        'q-from-v3 $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn q-from-v3 (v)
            match v $
              :v3 x y z
              quaternion 0 x y z
          :examples $ []
          :schema $ quote $ Fn quaternion.vector/V3 (-> Quaternion)
        'q-inverse $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn q-inverse (a)
            let
                l $ q-length2 a
              if (&= l 0) (eprintln "|length is zero:" a)
              q-scale (q-conjugate a) (&/ 1 l)
          :examples $ []
          :schema $ quote $ Fn Quaternion (-> Quaternion) (:features :io)
        'q-length $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn q-length (a)
            match a $
              :quaternion w x y z
              sqrt $ -> (&* x x)
                &+ $ &* y y
                &+ $ &* z z
                &+ $ &* w w
          :examples $ []
          :schema $ quote $ Fn Quaternion (-> Number)
        'q-length2 $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn q-length2 (a)
            match a $
              :quaternion w x y z
              -> (&* x x)
                &+ $ &* y y
                &+ $ &* z z
                &+ $ &* w w
          :examples $ []
          :schema $ quote $ Fn Quaternion (-> Number)
        'q-scale $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn q-scale (v n)
            match v $
              :quaternion w x y z
              quaternion (&* n w) (&* n x) (&* n y) (&* n z)
          :examples $ []
          :schema $ quote $ Fn Quaternion Number (-> Quaternion)
        'q-to-js $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn q-to-js (self)
            match self $
              :quaternion s x y z
              calcit.js/js-array x y z s
          :examples $ []
          :schema $ quote $ Fn Quaternion (-> JsObject) (:features :js-ffi)
        'q-to-v3 $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn q-to-v3 (self)
            match self $
              :quaternion s x y z
              do
                if (not= s 0) (eprintln "|s is not zero in quaternion when converting")
                v3 x y z
          :examples $ []
          :schema $ quote $ Fn Quaternion (-> quaternion.vector/V3) (:features :io)
        'quaternion $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn quaternion (s x y z) (Quaternion :quaternion s x y z)
          :examples $ []
          :schema $ quote $ Fn Number Number Number Number (-> Quaternion)
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns quaternion.core
          :require $ quaternion.vector :refer $ v3
    'quaternion.test $ %{} 'FileEntry
      :defs $ {}
        'assertion-failure-probe! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn assertion-failure-probe! ()
            if false &unit $ do (eprintln "|Failed assertion: false") (raise "|Expected-truthy-expression: false")
          :examples $ []
          :schema $ quote $ Fn (-> Unit)
        'main! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn main! () (run-tests)
          :examples $ []
          :schema $ quote $ Fn (-> Unit) (:features :io)
        'reload! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn reload! () (println |reload...) (run-tests)
          :examples $ []
          :schema $ quote $ Fn (-> Unit) (:features :io)
        'run-tests $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn run-tests () (test-add) (test-v-scale) (test-multiply) (test-complex) (test-v3) (test-quaternion)
          :examples $ []
          :schema $ quote $ Fn (-> Unit) (:features :io)
        'test-add $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn test-add ()
            assert= (quaternion -60 12 30 24)
              &q* (quaternion 1 2 3 4) (quaternion 5 6 7 8)
            assert= (complex 9 12)
              c+ (complex 1 2) (complex 3 4) (complex 5 6)
            assert= (complex 4 6)
              c+ (complex 1 2) (complex 3 4)
          :examples $ []
          :schema $ quote $ Fn (-> Unit)
        'test-complex $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn test-complex ()
            assert= (complex 2 -3)
              c-conjugate $ complex 2 3
            assert= (complex -7 22)
              c* (complex 2 3) (complex 4 5)
            assert= (complex -5 10)
              c* (complex 1 2) (complex 3 4)
            assert= (complex -85 20)
              c* (complex 1 2) (complex 3 4) (complex 5 6)
          :examples $ []
          :schema $ quote $ Fn (-> Unit)
        'test-multiply $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn test-multiply ()
            assert= (complex -5 10)
              &c* (complex 1 2) (complex 3 4)
            assert= (complex -5 10)
              c* (complex 1 2) (complex 3 4)
            assert= (complex -85 20)
              c* (complex 1 2) (complex 3 4) (complex 5 6)
          :examples $ []
          :schema $ quote $ Fn (-> Unit)
        'test-quaternion $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn test-quaternion ()
            assert= (quaternion 4 6 8 10)
              q+ (quaternion 0 1 2 3) (quaternion 4 5 6 7)
            assert= (v3 6 8 10)
              q-to-v3 $ quaternion 4 6 8 10
            let
                converted $ q-from-v3 $ v3 6 8 10
              assert= converted $ quaternion 0 6 8 10
            assert= (quaternion 6 6 6 6)
              q+ (quaternion 1 1 1 1) (quaternion 2 2 2 2) (quaternion 3 3 3 3)
          :examples $ []
          :schema $ quote $ Fn (-> Unit) (:features :io)
        'test-v-scale $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn test-v-scale ()
            assert=
              v-scale (v3 1 2 3) 4
              v3 4 8 12
            assert=
              c-scale (complex 1 2) 3
              complex 3 6
          :examples $ []
          :schema $ quote $ Fn (-> Unit)
        'test-v3 $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn test-v3 ()
            assert= (v3 5 7 9)
              v+ (v3 1 2 3) (v3 4 5 6)
            assert= 0 $ v-dot (v3 0 1 0) (v3 1 0 0)
            assert= (v3 0 0 -1)
              v-cross (v3 0 1 0) (v3 1 0 0)
            assert= (v3 12 15 18)
              v+ (v3 1 2 3) (v3 4 5 6) (v3 7 8 9)
            assert= (sqrt 14)
              v-length $ v3 1 2 3
            assert=
              Some $ v3 0 1 0
              try-v-normalize $ v3 0 4 0
            assert=
              Some $ v3 0 0 -1
              try-v-normalize $ v3 0 0 -8
            assert= None $ try-v-normalize $ v3 0 0 0
            assert= None $ try-v-normalize $ v3 (&/ 0 0) 1 0
            assert= None $ try-v-normalize $ v3 (&/ 1 0) 0 0
            assert=
              Some $ v3 1 -1 0
              try-v-reflect (v3 1 1 0) (v3 2 0 0)
            assert= None $ try-v-reflect (v3 1 1 0) (v3 0 0 0)
          :examples $ []
          :schema $ quote $ Fn (-> Unit)
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns quaternion.test
          :require
            quaternion.core :refer $ &q* quaternion q+ q-to-v3 q-from-v3
            quaternion.vector :refer $ v-scale v3 v+ v-dot v-cross v-length try-v-normalize try-v-reflect
            quaternion.complex :refer $ c+ c* &c* c-scale c-conjugate complex
    'quaternion.vector $ %{} 'FileEntry
      :defs $ {}
        '&v+ $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn &v+ (a b)
            match a $
              :v3 x y z
              match b $
                :v3 x2 y2 z2
                v3 (&+ x x2) (&+ y y2) (&+ z z2)
          :examples $ []
          :schema $ quote $ Fn V3 V3 (-> V3)
        '&v- $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn &v- (a b)
            match a $
              :v3 x y z
              match b $
                :v3 x2 y2 z2
                v3 (&- x x2) (&- y y2) (&- z z2)
          :examples $ []
          :schema $ quote $ Fn V3 V3 (-> V3)
        'V3 $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defenum V3 (:v3 Number Number Number)
          :examples $ []
          :schema $ quote EnumDef
        'try-v-normalize $ %{} 'CodeEntry
          :doc "|Pure checked vector normalization without IO side effects. Returns (Some unit-v) when the vector has a positive finite length, or None for zero-length, NaN, or Infinity inputs."
          :code $ quote $ defn try-v-normalize (v)
            let
                length $ v-length v
              if
                and (&> length 0)
                  &< length $ &/ 1 0
                Some $ v-scale v $ &/ 1 length
                , None
          :examples $ []
          :schema $ quote $ Fn V3
            -> $ Option V3
          :tests $ []
            %{} 'TestEntry (:name |normalizes-nonzero-vector)
              :code $ quote $ do
                assert=
                  Some $ v3 0 1 0
                  try-v-normalize $ v3 0 4 0
                assert=
                  Some $ v3 0 0 -1
                  try-v-normalize $ v3 0 0 -8
                match
                  try-v-normalize $ v3 3 4 0
                  (:none) (raise "|expected Some for nonzero vector")
                  (:some unit-v)
                    match unit-v $
                      :v3 x y z
                      do
                        assert= true $ &<
                          abs $ &- x 0.6
                          , 1e-12
                        assert= true $ &<
                          abs $ &- y 0.8
                          , 1e-12
                        assert= 0 z
            %{} 'TestEntry (:name |returns-none-for-zero-vector)
              :code $ quote $ assert= None
                try-v-normalize $ v3 0 0 0
            %{} 'TestEntry (:name |returns-none-for-nan-and-infinity)
              :code $ quote $ do
                assert= None $ try-v-normalize $ v3 (&/ 0 0) 1 0
                assert= None $ try-v-normalize $ v3 (&/ 1 0) 0 0
                assert= None $ try-v-normalize $ v3 1e308 1e308 0
        'try-v-reflect $ %{} 'CodeEntry
          :doc "|Pure checked vector reflection without IO side effects. Returns (Some reflected) when base has a positive finite length, or None for zero-length, NaN, or Infinity base vectors."
          :code $ quote $ defn try-v-reflect (a base)
            match (try-v-normalize base)
              (:none) None
              (:some base0)
                let
                    l $ v-dot a base0
                    a-shadow $ v-scale base0 l
                    b $ &v- a a-shadow
                  Some $ &v- a-shadow b
          :examples $ []
          :schema $ quote $ Fn V3 V3
            -> $ Option V3
          :tests $ []
            %{} 'TestEntry (:name |reflects-across-nonzero-base)
              :code $ quote $ assert=
                Some $ v3 1 -1 0
                try-v-reflect (v3 1 1 0) (v3 2 0 0)
            %{} 'TestEntry (:name |returns-none-for-zero-base)
              :code $ quote $ do
                assert= None $ try-v-reflect (v3 1 1 0) (v3 0 0 0)
                assert= None $ try-v-reflect (v3 1 1 0)
                  v3 (&/ 0 0) 1 0
                assert= None $ try-v-reflect (v3 1 1 0)
                  v3 (&/ 1 0) 0 0
        'v+ $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defmacro v+ (& xs)
            if (.empty? xs)
              quasiquote $ quaternion.vector/v3 0 0 0
              .foldl (.rest xs)
                .unwrap $ .first xs
                fn (acc y)
                  quasiquote $ quaternion.vector/&v+ ~acc ~y
          :examples $ []
          :schema $ quote $ Macro (& Syntax)
            -> $ Expr V3
        'v- $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defmacro v- (x & xs)
            .foldl xs x $ fn (acc y)
              quasiquote $ quaternion.vector/&v- ~acc ~y
          :examples $ []
          :schema $ quote $ Macro Syntax (& Syntax)
            -> $ Expr V3
        'v-cross $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn v-cross (v1 v2)
            match v1 $
              :v3 x1 y1 z1
              match v2 $
                :v3 x2 y2 z2
                v3
                  &- (&* y1 z2) (&* y2 z1)
                  &- (&* x2 z1) (&* x1 z2)
                  &- (&* x1 y2) (&* x2 y1)
          :examples $ []
          :schema $ quote $ Fn V3 V3 (-> V3)
        'v-dot $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn v-dot (v1 v2)
            match v1 $
              :v3 x1 y1 z1
              match v2 $
                :v3 x2 y2 z2
                -> (&* x1 x2)
                  &+ $ &* y1 y2
                  &+ $ &* z1 z2
          :examples $ []
          :schema $ quote $ Fn V3 V3 (-> Number)
        'v-length $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn v-length (a)
            match a $
              :v3 x y z
              sqrt $ -> (&* x x)
                &+ $ &* y y
                &+ $ &* z z
          :examples $ []
          :schema $ quote $ Fn V3 (-> Number)
        'v-normalize $ %{} 'CodeEntry
          :doc "|Normalize a 3D vector. Logs to stderr (:io) when length is 0 and returns v-scale v (&/ 1 length) (yielding NaN components for zero, NaN, or Infinity inputs). For pure checked normalization without :io, use try-v-normalize."
          :code $ quote $ defn v-normalize (v)
            match v $
              :v3 x y z
              let
                  length $ sqrt $ -> (&* x x)
                    &+ $ &* y y
                    &+ $ &* z z
                if (&= length 0) (eprintln "|Unexpected zero length:" length)
                v-scale v $ &/ 1 length
          :examples $ []
          :schema $ quote $ Fn V3 (-> V3) (:features :io)
        'v-reflect $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn v-reflect (a base)
            let
                base0 $ v-normalize base
                l $ v-dot a base0
                a-shadow $ v-scale base0 l
                b $ &v- a a-shadow
              &v- a-shadow b
          :examples $ []
          :schema $ quote $ Fn V3 V3 (-> V3) (:features :io)
        'v-scale $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn v-scale (v n)
            match v $
              :v3 x y z
              v3 (&* n x) (&* n y) (&* n z)
          :examples $ []
          :schema $ quote $ Fn V3 Number (-> V3)
        'v3 $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn v3 (x y z) (V3 :v3 x y z)
          :examples $ []
          :schema $ quote $ Fn Number Number Number (-> V3)
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns quaternion.vector
          :require $ quaternion.complex :refer $ complex
