#
# This file is part of Astarte.
#
# Copyright 2026 SECO Mind Srl
#
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
#    http://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.
#

defmodule Astarte.Core.Config do
  @moduledoc """
  Runtime configuration shared across Astarte services and libraries.
  """

  use Skogsra

  @envdoc """
  A string that uniquely identifies this Astarte instance.
  It is used to namespace Scylla keyspaces, AMQP vhosts, and OpenBao paths.
  Defaults to "".
  """
  app_env :astarte_instance_id, :astarte_core, :astarte_instance_id,
    os_env: "ASTARTE_INSTANCE_ID",
    default: "",
    type: :binary
end
