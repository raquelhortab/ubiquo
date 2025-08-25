module Ubiquo
  module Extensions
    module Module
      def self.included(klass)
        klass.extend ClassMethods
      end

      module ClassMethods
        def alias_method_chain(target, feature)
          aliased_target, punctuation = target.to_s.sub(/([?!=])$/, ''), $1
          with_method = "#{aliased_target}_with_#{feature}#{punctuation}"
          without_method = "#{aliased_target}_without_#{feature}#{punctuation}"

          # Prevent infinite recursion due to double aliasing
          return if instance_methods.include?(without_method.to_sym)

          # Rename original method
          alias_method without_method, target

          # Define new method calling the modified version
          define_method(target) do |*args, &block|
            send(with_method, *args, &block)
          end
        end
      end

    end
  end
end
