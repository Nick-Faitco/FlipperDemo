class FlipperToggleService
  def self.toggle(feature_key:, gate_key: 'boolean', new_value:, user:)
    feature = Flipper[feature_key]
    old_value = feature.enabled? ? 'enabled' : 'disabled'

    if new_value == 'enabled'
      feature.enable
    else
      feature.disable
    end

    FlipperAudit.create!(
      feature_key: feauture_key,
      gate_key: gate_key,
      old_value: old_value,
      new_value: new_value,
      user_id: user&.id,
      audited_at: Time.current
    )
  end
end