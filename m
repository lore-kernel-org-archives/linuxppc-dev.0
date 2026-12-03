Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FB8A606A322
	for <linuxppc-dev@archiver.kernel.org>; Thu,  3 Dec 2026 01:33:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SsDpx0DQ
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jfxwK1mqLz3bd0;
	Thu, 03 Dec 2026 12:33:21 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796261601;
	cv=none; b=WUhTwAiogilI5hDFsltJ6DH8a/qCd9/WFArDXC62qx0LvSyWCYi7QdkeltMwsfiMBP0J55cTs82b1VkRvJKKP4uvHzj8NWwpkcF76KQM3yKUmw23Rui7Z1dJ2PBB1k1zxOFKnPipwPe4IQ1kfeXvEHB84Ru2zgFmby3BxjT9E/IGGJUmmP/PnyOYnTNMNjmz4Vcr2i0HzYBFybdtGe+I1URlWh1MWmJCzutgaGqExyT4ghvVgh7BZPeZ/9oUoHl1EmHtIs7r2vKYYBldFT9Y1I6Xuevmu5/FH7hZ8zG9U5UFFwIZ95MMnUsasIR8PjtOV5AEDLPXZox8Rpw3JWnCmg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796261601; c=relaxed/relaxed;
	bh=3BNco6Qnyt4W/anFSVkM6M4KuD70BsN+mivmzavT2Ww=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type; b=jJgXxLTAbqARP9SpZb89VNl1iMvYnVOiafGFoRTuxgQr2gN3TF6EeW2u05+kUK1iBrtf1cT25r0o41xZ8gnUT2o1/icEAjgB9HVbrYVFlRGtpxUDdNRnFZ7hFlaGatCQS6nCiGjxp1CaezBMVGggeLeK7ZEKmcY4EB2aWmoI49TQ+6rCxLjVRaG4V8VSdbXLnWo9zjsAUF+HxeSAIEgLgF4+JJymQsCRx37xPTrAtXHnWPjVtGog5DwYxlKXjlxkoKlXYf2gdyPWJqX/7abH7j7qDf8n7C3Zl+7HV7Icw4zJxjE8tGIU72CB7DJmFoYBsIxBZjcV1Hfgh+FAjYYsIg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SsDpx0DQ; dkim-atps=neutral; spf=pass (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=mhiramat@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SsDpx0DQ;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=mhiramat@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [IPv6:2600:3c04:e001:324:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jfxwJ0Wzgz30WS
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 03 Dec 2026 12:33:20 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 0185E60D4D;
	Thu,  3 Dec 2026 01:33:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 182381F000C1;
	Thu,  3 Dec 2026 01:33:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796261596;
	bh=3BNco6Qnyt4W/anFSVkM6M4KuD70BsN+mivmzavT2Ww=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SsDpx0DQN8Hh15jUWp6HJXwYZxwGO/J0jJN49rDnawYxNM6zb+SsRoITOWFT6mhWh
	 OXQICs2WMfjqjRSVCPkWXL3/UjY+s1hwxcTcw7FlVAZPsDDMN8YeoKJdrCIjdnKRnW
	 EUoe/G5ngYJaXwFr1izPBpsxZuhpUI7vc0xrKmti67DwXaIuxgYQMZJImgUuyLsMIO
	 6k5UWxofSdFpWWmP9fLj0KNqGENgLp8NRs6hDQxPrFWQz/jKJiWFB3oDd1fBP8L1ZZ
	 Qv7zvAv4EroCOeAn2O5MNhTDR45FwzOZHmSN7LdeJie26Fv4WIauTvt+eIti9C7zZr
	 RCk+f7aS1jcCA==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Steven Rostedt <rostedt@goodmis.org>
Cc: song@kernel.org, linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, live-patching@vger.kernel.org, linux-arch@vger.kernel.org, linux-arm-kernel@lists.infradead.org, linuxppc-dev@lists.ozlabs.org, linux-riscv@lists.infradead.org, bpf@vger.kernel.org, mark.rutland@arm.com, peterz@infradead.org, tglx@kernel.org, frederic@kernel.org, paulmck@kernel.org, catalin.marinas@arm.com, will@kernel.org, maddy@linux.ibm.com, mpe@ellerman.id.au, npiggin@gmail.com, chleroy@kernel.org, pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org, ojeda@kernel.org, kernel-team@meta.com
Subject: Re: [PATCH v3 00/22] Move notrace from inline to __always_inline
Date: Thu, 03 Dec 2026 10:33:09 +0900
Message-ID: <undine-1796261589185057774-8ff3144da289638c@undined.local>
X-Mailer: UndineD 0.1
In-Reply-To: <20261202121150.15e37fc8@gandalf.local.home>
References: <20261201042201.3199928-1-song@kernel.org> <undine-1796219381766788557-2cd50063816d16a4@undined.local> <20261202121150.15e37fc8@gandalf.local.home>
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
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 2 Dec 2026 12:11:50 -0500, Steven Rostedt <rostedt@goodmis.org> wrote:
> On Wed, 02 Dec 2026 22:49:41 +0900
> "Masami Hiramatsu (Google)" <mhiramat@kernel.org> wrote:
> 
> > More importantly, there is a structural maintainability problem.
> > It is impossible to know in advance whether a `static inline` helper
> > function will actually be inlined or generated as standalone code.
> > Unlike `noinstr` on x86, there is no compile-time check tool
> > (such as objtool) detecting - across different architectures -
> > calls from a function marked `notrace` to a function that is
> > traceable.
> > 
> > So, I am opposed to making global semantic changes before such tools
> > are in place.
> 
> Could simply add a config to make all inline nops. If you really need
> something inlined, you use __always_inline.

As David mentioned, depends on the optimization level, normal
"static" functions can be inlined silently. Maybe what Song need is
a config option to set "-fno-inline". :( 

Thank you,

-- 
Masami Hiramatsu (Google) <mhiramat@kernel.org>

