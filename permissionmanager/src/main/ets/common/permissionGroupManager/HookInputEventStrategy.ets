/*
 * Copyright (c) 2026 Huawei Device Co., Ltd.
 * Licensed under the Apache License, Version 2.0 (the "License");
 * you may not use this file except in compliance with the License.
 * You may obtain a copy of the License at
 *
 *     http://www.apache.org/licenses/LICENSE-2.0
 *
 * Unless required by applicable law or agreed to in writing, software
 * distributed under the License is distributed on an "AS IS" BASIS,
 * WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
 * See the License for the specific language governing permissions and
 * limitations under the License.
 */

import { BasePermissionStrategy } from '../base/BasePermissionStrategy';
import { Permission, PermissionGroup } from '../model/definition';
import { PermissionGroupConfig } from '../model/typedef';
import { DeviceUtil } from '../utils/deviceUtil';

const groupConfig: PermissionGroupConfig = new PermissionGroupConfig({
  groupName: PermissionGroup.HOOK_INPUT_EVENT,
  permissions: [Permission.HOOK_KEY_EVENT, Permission.HOOK_INPUT_EVENT, Permission.INPUT_RECORDING, Permission.OPERATE_TEXT_ACROSS_APPLICATION],
  icon: $r('app.media.ic_public_keyboard'),
  title: '',
  reason: '',
  buttonList: []
})

export class HookInputEventStrategy extends BasePermissionStrategy {
  public override getPermissionGroupConfig(): PermissionGroupConfig {
    return groupConfig;
  }

  public override getGroupTitle(appName: string, locationFlag: number): ResourceStr {
    return $r('app.string.group_label_hook_input_event', appName);
  }
  public override isSupport(permission: Permission): boolean {
    return DeviceUtil.isPC();
  }
}
