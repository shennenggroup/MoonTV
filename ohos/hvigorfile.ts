import { hvigor } from '@hvigor/hvigor-core'

export default {
  app: {
    signingConfigs: [],
    products: [
      {
        name: 'default',
        signingConfig: 'default',
        compatibleSdkVersion: 9,
        runtimeOS: 'HarmonyOS'
      }
    ]
  },
  modules: [
    {
      name: 'entry',
      srcPath: './entry',
      targets: [
        {
          name: 'default',
          applyToProducts: ['default']
        }
      ]
    }
  ]
}