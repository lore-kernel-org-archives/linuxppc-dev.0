Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B67FF606A31F
	for <linuxppc-dev@archiver.kernel.org>; Thu, 31 Dec 2026 07:31:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q3e2MweO
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4k0JXT36fsz2ySN;
	Thu, 31 Dec 2026 18:31:21 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798702281;
	cv=none; b=PM3MCz8o4XaZ2bUCqeJcCORCvZJPN6+WOZZw/kSgGFKb4kgaj5NY30Qn8O/mrj09pkS2SYpuPXvTYeCh9KHGdKojl9aqNfg0zOiowcxPxrhNL7xpM5xw9VPz5mSk9uzABRfh1qZN0DTomgQCsEYJY+IfT9c75uyqT5rG9pYukAm2otJPAfIIGN0HlDIS17s+tWENlqc6DHtRCuvRJvojhGy+9CgwtYW9t4pIdXFDd9+9xOnfHCTlgeKhJ3oM9ukuTqhdK12s+26wIxWsfIlRir3AjB4FjotIOPux8aGqx0aVsKr8o8ZmaIOhEcVKMcP6BBp6dCw+HBUvAzkHeF/qjA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798702281; c=relaxed/relaxed;
	bh=pL5UNhLh12IN5SaAjgzhjXcqQtSfW8H/WxtTeyN7Gaw=;
	h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type; b=ImYa/3ealwSqBE3tpqPdYbLr5jPf+eyavkI7pgIp63vxZSaSmTIWyesT/CIW5EPp2B1c5JU3UN20TY4o3FJRuZwq9y97ccNKF8Xt7cPK7HOf53JChBSQd7OFEOqjxgi0ajocVuXi0j+tgqMZNfD0mZM9C1dRyzhmiDqlZVNw29MS4PVHJPEwx4uxF+1DLARSHNaI6GYbpbzI6nWUl6jmEqWufGV0yOyfjfyfzdSY4FWUpTt12tXh1KD8fmsf68nL7wyuoPqf6irHV/N7LAfcqyj8s4P1MjxlRZMiuOgk+CiE7v1+bDNklwBKMjFmmQ/6UuErTRj983ksq3uY4bH3JA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q3e2MweO; dkim-atps=neutral; spf=pass (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=krzk@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q3e2MweO;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=krzk@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4k0JXR67gHz2yRC
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 31 Dec 2026 18:31:19 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 7A873413DC;
	Thu, 31 Dec 2026 07:31:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 416F11F000DB;
	Thu, 31 Dec 2026 07:31:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798702277;
	bh=pL5UNhLh12IN5SaAjgzhjXcqQtSfW8H/WxtTeyN7Gaw=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=Q3e2MweO1OXAHrfHL8KN6jmhO3QHm6gDRktzfsPBtGxzjtB7/i4zQrS+Xx5c7xKWb
	 Gz8fEFZhzYuFVHzTNzEUNMempBl9P90FWGllWXw0J+lQ/SZEWQ+8dZ8lXJCtnx+Hzl
	 l62HqKt0iO2ZF+B5IMWpPke4IFt4d9dvtW9Ql6QY7i06eIu1gHO8xKvhhokcohfFzq
	 Q/RMyKxVkwEbjd4bT8OQKX4eEGqGTGmJKsKgUe/lQMDpsiAiFGT2jfxkGpbdwivCZV
	 lTQCB8AJbV1jdXJVO/SJnlbtrcSyGpAyN1fcs1+ts+CxpqvldMBcje2Hd3B2ZaAlQ2
	 fg+aVapdqUvXg==
Message-ID: <8371cc49-10fe-4376-832a-da9d1f8148a3@kernel.org>
Date: Thu, 31 Dec 2026 08:31:08 +0100
X-Mailing-List: linuxppc-dev@lists.ozlabs.org
List-Id: <linuxppc-dev.lists.ozlabs.org>
List-Help: <mailto:linuxppc-dev+help@lists.ozlabs.org>
List-Owner: <mailto:linuxppc-dev+owner@lists.ozlabs.org>
List-Post: <mailto:linuxppc-dev@lists.ozlabs.org>
List-Archive: <https://lore.kernel.org/linuxppc-dev/>,
  <https://lists.ozlabs.org/pipermail/linuxppc-dev/>
List-Subscribe: <mailto:linuxppc-dev+subscribe@lists.ozlabs.org>,
  <mailto:linuxppc-dev+subscribe-digest@lists.ozlabs.org>,
  <mailto:linuxppc-dev+subscribe-nomail@lists.ozlabs.org>
Precedence: list
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH v2 1/5] dt-bindings: perf: Describe IBM Power PMU
To: Shivani Nittor <shivani@linux.ibm.com>, linuxppc-dev@lists.ozlabs.org
Cc: devicetree@vger.kernel.org, mpe@ellerman.id.au, npiggin@gmail.com,
 maddy@linux.ibm.com, chleroy@kernel.org, ritesh.list@gmail.com,
 sshegde@linux.ibm.com, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org, linux-kernel@vger.kernel.org, atrajeev@linux.ibm.com
References: <20261230091413.516195-1-shivani@linux.ibm.com>
 <20261230091413.516195-2-shivani@linux.ibm.com>
From: Krzysztof Kozlowski <krzk@kernel.org>
Content-Language: en-US
Autocrypt: addr=krzk@kernel.org; keydata=
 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
In-Reply-To: <20261230091413.516195-2-shivani@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-18.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 30/12/2026 10:14, Shivani Nittor wrote:
> Add a Device Tree binding to describe the Performance Monitoring
> Unit (PMU) of IBM Power processors.
> 
> The binding defines the PMU properties required by the DTS-based
> PowerPC perf driver to discover PMU capabilities, event encodings,
> control register mappings and event scheduling constraints from
> the device tree.
> 
> The binding describes the following:
> 
> - PMU identification properties, including compatible, pmu-name,
>   pmu-version and ibm,nr-pmc.
> 
> - Programmable counter configuration, including counter count,
>   width and base address.
> 
> - Control register definitions and their corresponding SPR
>   numbers.
> 
> - Event code format fields and their mappings to MMCR registers,
>   including per-counter field placement.
> 
> - PMU event descriptions with support for 32-bit and 64-bit
>   event codes.
> 
> - Event scheduling constraints covering counter restrictions,
>   sampling, threshold, cache, privilege and other PMU-specific
>   capabilities.
> 
> This binding provides a standardized representation of Power
> PMU hardware characteristics and enables the driver to obtain
> PMU descriptions from the device tree rather than relying
> entirely on hard-coded architecture-specific tables.
> 
> Signed-off-by: Shivani Nittor <shivani@linux.ibm.com>
> ---
>  .../bindings/perf/ibm,power-pmu.yaml          | 670 ++++++++++++++++++
>  1 file changed, 670 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/perf/ibm,power-pmu.yaml
> 
> diff --git a/Documentation/devicetree/bindings/perf/ibm,power-pmu.yaml b/Documentation/devicetree/bindings/perf/ibm,power-pmu.yaml
> new file mode 100644
> index 000000000000..7159c1dc405f
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/perf/ibm,power-pmu.yaml
> @@ -0,0 +1,670 @@
> +# SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/perf/ibm,power-pmu.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: IBM Power CPU Performance Monitoring Unit
> +
> +maintainers:
> +  - Madhavan Srinivasan <maddy@linux.ibm.com>
> +
> +description: |
> +  Describes the CPU Performance Monitoring Unit (PMU) of an IBM Power
> +  processor as data, so that the powerpc perf driver (pmu_dts) can build its
> +  event list, event-encoding rules and scheduling constraints from the device
> +  tree instead of from hard-coded tables.
> +
> +  The PMU node is the "pmu" child of a "pmus" container, so its path is
> +  /pmus/pmu. The driver looks it up by this exact path, which is why the node
> +  has no unit address and no "reg" property. The container is a pure grouping
> +  node and is not covered by this schema.
> +
> +  Terminology used below:
> +    - "event code" is the raw 64-bit value a user passes as config to perf.
> +    - "control register" is one of the MMCR registers programmed from the
> +      event code. The index of a control register (the "reg" of its
> +      ctrl-reg@N node) is the index used by the driver for its per-register
> +      values: 0 = MMCR0, 1 = MMCR1, 2 = MMCR2, 3 = MMCR3, 4 = MMCRA.
> +    - "constraint" is a (mask, value) pair that the perf core uses to decide
> +      whether a group of events can be scheduled on the counters together.
> +
> +  event-code-format describes how fields of the event code are copied into
> +  control registers. A field is placed in one of two ways:
> +    - at a fixed position, with ibm,target-fields = <first last>, or
> +    - at a per-counter position, with ibm,target-field-base and
> +      ibm,target-field-shift. The destination bit offset for counter N (1-based)
> +      is ibm,target-field-base - N * ibm,target-field-shift.
> +  Fields are programmed for counters 1 to 4 only. Counters 5 and 6 are
> +  restricted to a single event each in constraints/pmc-constraints and are
> +  not programmed through event-code-format.
> +
> +  Some properties specific to this binding carry the "ibm," vendor prefix.
> +  Property names use hyphens.
> +
> +properties:
> +  $nodename:
> +    const: pmu
> +
> +  compatible:
> +    const: ibm,power-pmu
> +
> +  status:
> +    enum: [okay, disabled]

So you sent us pure slop.

NAK

Please start from scratch from tutorials or DTS101 slides...


Best regards,
Krzysztof

