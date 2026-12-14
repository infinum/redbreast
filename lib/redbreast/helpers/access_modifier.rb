module Redbreast
  module Helper
    # Resolves the access modifier of generated Swift code from the bundle's configuration
    module AccessModifier
      DEFAULT = 'public'.freeze
      NONE = 'none'.freeze
      SUPPORTED = ['public', 'package', 'internal', NONE, 'private', 'fileprivate'].freeze
      IMPORTABLE = %w[public package].freeze

      # Prefix for generated declarations, e.g. "public " or "" when no modifier is used.
      def access_prefix
        access_modifier == NONE ? '' : "#{access_modifier} "
      end

      # Prefix for the import, so that it is not more visible than the declarations using it.
      def import_prefix
        IMPORTABLE.include?(access_modifier) ? "#{access_modifier} " : ''
      end

      private

      def access_modifier
        modifier = (bundle[:accessModifier] || DEFAULT).to_s
        return modifier if SUPPORTED.include?(modifier)

        raise ArgumentError, "Unsupported accessModifier '#{modifier}' for bundle #{bundle[:name]}. " \
                             "Supported values: #{SUPPORTED.join(', ')}."
      end
    end
  end
end
