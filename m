Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A5C4606A31F
	for <linuxppc-dev@archiver.kernel.org>; Tue, 15 Dec 2026 09:20:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j7FwU8uJ
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jpWjN6sdmz3c8D;
	Tue, 15 Dec 2026 20:20:08 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797326408;
	cv=none; b=n0tbhVEPMCjMTHT8EZ/m26Y5jfkhfBjyldwg+Cd9x+Jq5aFwVCOJwfDTD9bJSVRvDsuwWIDZYtRzs22MJbpD5BgoTbC9YHaq1eIblQfW0EtsmE4XHaK0A8fp95aLc9EmfJ+tQx/n7NukafEV1n7HxD3h3Y7T8I9MvqLomO9CS5NnXRTmDBAQEK+ldxE2x6U7+SgZoTED43EdNrgw8K86bVb0f4pz9g2EzqjjZL0LU/4XE9sHSP0BNxBd98GsXQlsnIzRbJmzmZ4vaoCt4wQOC28l4vV8ZpqH29dHsxAcx9cZ1kb0lENPtZRUnVoF8NcM68Hv/0i8wZBHMWsO1M+QMA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797326408; c=relaxed/relaxed;
	bh=d0ki+J+B4drCxrieXC+VxdCWCFOTlfzXxsrGlIHw50Y=;
	h=Content-Type:MIME-Version:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc; b=UeXxXyajQPLAJ5F/i4mippBdofzs3LCHVznHAIeaqI6KtUr+vdPtepbhwlXrt7iRtGju9/5HInzSWKQeyF44rNbF5QzAimM3XiE8zjaDVM7GJWjfXkZz5ZIr09J6HhG5F1UX4bQQloS4Q7vgx1a3i4tByGpC2uu+GyF47CyYJU2TF+DFPgcCEsliHAKtuc4reKjcpg5crQ5sSDgehXE47mYmwmJLG8FV1RQdBU++JvV9G6SYSmFyJoeZcGAmMthLr4w19AveENNA2ZZL+ZWNqbL3/Zs9KBz/zb2YPRUemZElpx5kRGg+4qHbBVF7diTA0CmDCGsVvVwGKrBguRizEQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j7FwU8uJ; dkim-atps=neutral; spf=pass (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=patchwork-bot+netdevbpf@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j7FwU8uJ;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=patchwork-bot+netdevbpf@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jpWjN03PVz3c2v
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 15 Dec 2026 20:20:07 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 08B8C62048;
	Tue, 15 Dec 2026 09:20:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AB2171F0156A;
	Tue, 15 Dec 2026 09:20:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797326405;
	bh=d0ki+J+B4drCxrieXC+VxdCWCFOTlfzXxsrGlIHw50Y=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=j7FwU8uJXM8Lefp+TKDKLdNen57yNeWW2N03rvN7m9qm+Ta0Jmw2fuYc6ClhEB9/b
	 qGf27Xg2wDwuvnysRBqs+406ZFtZQYSl/606IS71k0bsRyUMVlfM4eOGIaID0RAtB5
	 8905bMQ8x5lm7cXp6O177Qi/cR5+LhcmdQY1/FzpRvV2ijrFxp2B1HUbivIfnIbx57
	 e6Hs7Z36R3X4c8zOSf94GiKSh1o7AKtS3RdW78+YnLaWFS4mOMXEdhDAbaOwqIrFQR
	 4RyvFYmDHXKui7cvG7w7o/AroZd6yPSz5xsjH5JrHlf+rJU3embaFUGTZA6B6iiLQT
	 JMoIRNQenI/3w==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96B92391B045;
	Tue, 15 Dec 2026 09:20:05 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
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
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH net-next v2] ppp: retire BSD-Compress
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179732640441.3982578.14455910312939333764.git-patchwork-notify@kernel.org>
Date: Tue, 15 Dec 2026 09:20:04 +0000
References: <20261211040148.10675-1-qingfang.deng@linux.dev>
In-Reply-To: <20261211040148.10675-1-qingfang.deng@linux.dev>
To: Qingfang Deng <qingfang.deng@linux.dev>
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, willemb@google.com, horms@kernel.org, corbet@lwn.net,
 skhan@linuxfoundation.org, rdunlap@infradead.org, linux@armlinux.org.uk,
 aaro.koskinen@iki.fi, jmkrzyszt@gmail.com, tony@atomide.com,
 andreas@kemnade.info, khilman@baylibre.com, rogerq@kernel.org,
 chenhuacai@kernel.org, kernel@xen0n.name, geert@linux-m68k.org,
 tsbogend@alpha.franken.de, James.Bottomley@HansenPartnership.com,
 deller@gmx.de, maddy@linux.ibm.com, mpe@ellerman.id.au, npiggin@gmail.com,
 chleroy@kernel.org, ritesh.list@gmail.com, sshegde@linux.ibm.com,
 hca@linux.ibm.com, gor@linux.ibm.com, agordeev@linux.ibm.com,
 borntraeger@linux.ibm.com, svens@linux.ibm.com, ysato@users.sourceforge.jp,
 dalias@libc.org, glaubitz@physik.fu-berlin.de, andreas@gaisler.com,
 andrew+netdev@lunn.ch, linusw@kernel.org, arnd@arndb.de,
 enelsonmoore@gmail.com, alexander.sverdlin@siemens.com,
 alexandre.belloni@bootlin.com, nicolas.ferre@microchip.com,
 ebiggers@kernel.org, dhowells@redhat.com,
 krzysztof.kozlowski@oss.qualcomm.com, tzimmermann@suse.de,
 jirislaby@kernel.org, nb@tipi-net.de, mail@birger-koblitz.de,
 herbert@gondor.apana.org.au, akpm@linux-foundation.org,
 sakamo.ryota@gmail.com, note351@hotmail.com, daniel@iogearbox.net,
 fmancera@suse.de, p.pisati@gmail.com, carlos.bilbao@kernel.org,
 iacobcatalin@gmail.com, stephen@networkplumber.org, jack@suse.cz,
 gregkh@linuxfoundation.org, jes@trained-monkey.org,
 25181214217@stu.xidian.edu.cn, razor@blackwall.org, rppt@kernel.org,
 ardb@kernel.org, schnelle@linux.ibm.com, pasic@linux.ibm.com,
 meted@linux.ibm.com, sd@queasysnail.net, julianbraha@gmail.com,
 netdev@vger.kernel.org, linux-doc@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-omap@vger.kernel.org,
 loongarch@lists.linux.dev, linux-m68k@lists.linux-m68k.org,
 linux-mips@vger.kernel.org, linux-parisc@vger.kernel.org,
 linuxppc-dev@lists.ozlabs.org, linux-s390@vger.kernel.org,
 linux-sh@vger.kernel.org, sparclinux@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-ppp@vger.kernel.org,
 linux-kselftest@vger.kernel.org, paulus@ozlabs.org, jaco@uls.co.za,
 carlsonj@workingcode.com, pali@kernel.org, gnault@redhat.com,
 julius@bairaktaris.de, r.smirnov@omp.ru, s.shtylyov@omp.ru,
 lvc-project@linuxtesting.org
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello:

This patch was applied to netdev/net-next.git (main)
by Paolo Abeni <pabeni@redhat.com>:

On Fri, 11 Dec 2026 12:01:01 +0800 you wrote:
> On an x86-64 PPP-over-PTY test link, bsd_decompress() rejects the first
> compressed packet with DECOMP_FATALERROR. pppd logs
> "Lost compression sync: disabling compression" and the link continues
> uncompressed.
> 
> The decoder extracts each LZW code with accm >> (32 - n_bits), then
> shifts accm left by n_bits to discard it. On 64-bit kernels the
> unsigned long accumulator retains the consumed bits above bit 31 and
> the next extraction reads them back. With a fresh dictionary, the 9-bit
> literals 0x21 and 0x45 yield 0x4245 for the second code, outside the
> valid range.
> 
> [...]

Here is the summary with links:
  - [net-next,v2] ppp: retire BSD-Compress
    https://git.kernel.org/netdev/net-next/c/8bfefbc8a656

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



