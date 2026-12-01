Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE716606A31A
	for <linuxppc-dev@archiver.kernel.org>; Tue,  1 Dec 2026 22:04:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YEY2Y9xT
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jfFKR0v43z3fQR;
	Wed, 02 Dec 2026 09:04:11 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796162651;
	cv=none; b=IFhZ4vROIUX2TrKXhrsD6eoXU0Q8Ds8QbIrsXZmxIcPG+8fr8lno8qAQ/wTBuxcrYfaJqZNQbVVzejL+ztCdE4Hgb4KnExluEAgb1tcxjKbL7/d2tve8ZrxVGEkygauXeuBKlpV0D6XkkVs/NW+mDb+i4yI6x2W7eVynpSAQwILsDdiFR5kDts8W6eGNMG+AIVjpIzv5Z5DzQChB00BlWxBfxRYTjOP5vV9rvngHdH/Y3PIn5h7ThWlyurgpmfrHztxT8MhWEmL248ZyLqCE9B6gysr77pWGwwGKjY0GDwIKHZ//g6c1ARKJpSFuFkPI/0v5PBpdKFivyByH/kNUtA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796162651; c=relaxed/relaxed;
	bh=FN2umM8zjAz66itW3jMwJlw7SwcBCSPkNsV5cL8dMns=;
	h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type; b=dtlIlBU1MrLMpj/FYuxg8U6l7/bOPgUdqLx8efIUVClZIRe5gCTK0/0ZMgOcbVpjRwkI5ezuUQjv5TESu7hk8sfQR3eexAjdzAruKS6oJvDmpZ3sQU4PiydN6kdm2I6dLNLIC5OMaE1sobfKGPNs3E5HPoRhzzll0nWKZN1ySeoLxmoRThP1ieYzoBydzlpo8THHVcVsZ1Cb+ZP9/dSXVgTTffJccaCZV/tCyHePGclgpc+hek7vd1Q+LVMMGoucrqeBWDBPorDrvqKpLtKV2zCL1rtmyV7NJZHJXCv91CIXWaqG64vZRx+phGaNdp3CKguCCPLaGodbWy5m4XrWvQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YEY2Y9xT; dkim-atps=neutral; spf=pass (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=chleroy@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YEY2Y9xT;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=chleroy@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [IPv6:2600:3c04:e001:324:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jfFKQ1MySz3fKp
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 02 Dec 2026 09:04:10 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 8DF536190C;
	Tue,  1 Dec 2026 22:04:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 180CF1F000C1;
	Tue,  1 Dec 2026 22:03:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796162647;
	bh=FN2umM8zjAz66itW3jMwJlw7SwcBCSPkNsV5cL8dMns=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=YEY2Y9xTC37bkPjJIxJZYsPABFSFbOCk67Y4ERe7Ni0UWFpNyEQ11jxl6+5EQZps2
	 7sRmSJMFXsQmFWK5sryK9KHk3XwKwMN9k5J7rDR4kHa00Q2aqU/ICtB9t8l3B0gqNz
	 E1MOdbooSxG9lsyt37jYZFHABXfIyaYMGtMqaisV7P2rXtArk9cti0qhOFJULK/cwb
	 t4hTjJnI53BteT7f4aqYhiq66Go0lu1SP6NvdbkUDlax3NlxmsX8gHkYr/vzu8MQe4
	 V9F3YYeuCliK0BZQdttmR47OOETjDcmsaa4ZMotM3fZ4Zu39ZmoQbaVryXxLGfHlj/
	 jpgOg8n82zWeA==
Message-ID: <c031cef6-6796-47a1-8465-9dcf2198b479@kernel.org>
Date: Tue, 1 Dec 2026 23:03:55 +0100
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
Subject: Re: [PATCH v3 00/22] Move notrace from inline to __always_inline
To: David Laight <david.laight.linux@gmail.com>, Song Liu <song@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org,
 live-patching@vger.kernel.org, linux-arch@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linuxppc-dev@lists.ozlabs.org,
 linux-riscv@lists.infradead.org, bpf@vger.kernel.org, rostedt@goodmis.org,
 mhiramat@kernel.org, mark.rutland@arm.com, peterz@infradead.org,
 tglx@kernel.org, frederic@kernel.org, paulmck@kernel.org,
 catalin.marinas@arm.com, will@kernel.org, maddy@linux.ibm.com,
 mpe@ellerman.id.au, npiggin@gmail.com, pjw@kernel.org, palmer@dabbelt.com,
 aou@eecs.berkeley.edu, alex@ghiti.fr, ast@kernel.org, daniel@iogearbox.net,
 andrii@kernel.org, ojeda@kernel.org, kernel-team@meta.com
References: <20261201042201.3199928-1-song@kernel.org>
 <20261201111333.2bc36726@pumpkin>
Content-Language: fr-FR
From: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
In-Reply-To: <20261201111333.2bc36726@pumpkin>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



Le 01/12/2026 à 12:13, David Laight a écrit :
> On Mon, 30 Nov 2026 20:21:39 -0800
> Song Liu <song@kernel.org> wrote:
> 
>> Since commit 45959ee7aa64 ("ftrace: Do not function trace inlined
>> functions"), every function marked inline is also notrace. When the
>> compiler does not inline such a function, the out-of-line copy cannot
>> be traced with ftrace, cannot be a BPF fentry/fexit target, and cannot
>> be livepatched.
> 
> That seems entirely reasonable to me.
> Anything marked inline is really expected to be inlined (even if the
> compiler decides otherwise).

Obviously not, see commit 60a3cdd06394 ("x86: add optimized inlining")

Christophe

