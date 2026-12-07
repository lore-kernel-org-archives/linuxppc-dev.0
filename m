Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9811606A697
	for <linuxppc-dev@archiver.kernel.org>; Mon,  7 Dec 2026 05:12:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z/X4u6kX
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jjVbM4MXGz2xlh;
	Mon, 07 Dec 2026 16:12:31 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:39::"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796620351;
	cv=none; b=aKoc/Kyb4h6tUhzWdMNVeRIhxt5ACs2ajMj8O+TvjzJKlzQa6asYZPbWHeYDRUTymQaeTqcYIVeI8BMat0FrT1jMVqPJiPLc8X5VMtCkLArjAdUs1xtICKW1pytutddsAy6ipfgOrhZCW/SQ0HNWrlGC9kANvhur7IJ/VMQxZQb08eCv8105ciU2ECCU9nGeBQeGzhlrxnU+OjGtmmw2+WgECWWlShJfBq2c9BoQSFoTcGl2ysyCmHgLpzHcIfN7N8StaQnpHc+n8i7MgaVSsCqrxF8WwIVAmRBWFtfV26/KA2gjPDP+oGn8Av/QUIEAaMuR6stPAXCVuWy6VflxzQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796620351; c=relaxed/relaxed;
	bh=rkScANBDaq1LxJYec98rdCRII2MvNhn4NXEeM59IFjo=;
	h=Message-ID:Date:MIME-Version:Subject:From:To:Cc:References:
	 In-Reply-To:Content-Type; b=SxRaerqrdJ4t8of3ckhsOK8Fa0b9++p3oMMfcx6Sy+m/OUR+PEWK8NctAG45CTBTN5ofBto7UUUvetgUcb76MATm5+M+StzdzpnZgdpUQE0kBOSrawizU94FeRVJXfA8oSARHkdyLHMeeF5hk7SJzJ2BPeuO/9G3BEdkJlx2w5oYJfE17rlZlzWrvsFgiZfRBaemD9UBztLI7yasnz/Fp9CCPze/dl2IX0e0EmSzwXCDVhNjnt7MaO0MYSYsTLpmxlPQ8MBm5X61fvE49YuTbNiU3kdCVTm60hTbj9ea+vU7pautCJ9j1Z1qcCjsd3X9QDRR2qDQrO0Cz0I2YPDAZA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z/X4u6kX; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:39::; helo=mail-pj2-x00.google.com; envelope-from=enelsonmoore@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z/X4u6kX;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:39::; helo=mail-pj2-x00.google.com; envelope-from=enelsonmoore@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-pj2-x00.google.com (mail-pj2-x00.google.com [IPv6:2607:f8b0:4864:39::])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jjVbL68D1z2xjN
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 07 Dec 2026 16:12:30 +1100 (AEDT)
Received: by mail-pj2-x00.google.com with SMTP id 98e67ed59e1d1-3b41c8d9767so1352190a91.1
        for <linuxppc-dev@lists.ozlabs.org>; Sun, 06 Dec 2026 21:12:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796620348; x=1797225148; darn=lists.ozlabs.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=rkScANBDaq1LxJYec98rdCRII2MvNhn4NXEeM59IFjo=;
        b=z/X4u6kX/yOtxpp5FFpHKQ2mEBEC+wFa39S+vdGlrNGSek/On91zQrzzI+qWNbf7dj
         EsV3r4ggo/CLHgu/Ot3x4o+vazcbgo6WNoxH/0+KpWPiZXKn8jW52rBMeBQEeAbWoMCp
         sguhDCgtEDlkFLsDmN8CAyv9Hgl0LWahSYsfqKRQBaqBVV/dpacfUZh2q2dIXbNrpJJS
         P0n/rKJkXfHeIBxwH4O/fqZMuQbJpL0bgUwuG/Qfvrq9LVWPPhQCRnjeXLtgFoYAJuWa
         K9s5L7oiJ4OBIQivmjS04fMe1AboBbkSHloGdFmiYzrTpwSZn4x1nDZN7bDoQcwlOXh6
         RDAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796620348; x=1797225148;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rkScANBDaq1LxJYec98rdCRII2MvNhn4NXEeM59IFjo=;
        b=MPm5OiRvMECuhHPNaZxPLaM/nnINRlRUrdyanFnagigx88PdIr5l8rD2mh0jNtT9l5
         EpzlnoT7B2K//cMX6bQUfH3gVok1HVW98i3MCoN1gvzih8Hal5IKiKzI+h5oZm3wV6Ai
         FC5hx26pP76K4rFrFRrX+vNNTwAyo2tJFbKR5/PbRNG/4eXnorxJGCh7rCEBFwUelYCG
         JhphSOeaPxckyt7vskgypDz3GAjOoz2FU2NfcErDCmuEMs4EVGsgWUE3WgbMCqFrnkTq
         IySZMPqF7tkvigkGYaSd8CsqmSR7ZBY+nhmSaHaRW6mmnD2PPYZNpGppt7oTPgYlQmoj
         oSTw==
X-Forwarded-Encrypted: i=1; AL+hErHfQZEwAzWY2RuONFUfMmmoPoMHSsHvH2Q39vsts5tJft/fdvS8aWxvF47QPr7IG/2ke1zwn33o2KWlAKM=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uF1ZhRAwKcry5hY9r5P21i54AP9C4gU4ySi7v1g6kQrSvcgehtM
	QCsg/dwdnM8PiWdVoi/vFPkDuNWbDQN8Kh8Yaj+y62OPDfWFYW/7gEuP
X-Gm-Gg: AZFdTZfNnLC7h7a/1WgudIxmLzjHep61D3L+aN/kSamVXm5EDChULIelWsCPUFx1Fl0
	pQWcu1V4ZjvZp6mMYRsomyaCAWzo3VoLJ9P3uk1PoYJ6ZgDRh2NSGWWPjb4vfokOXNG4PkC8ekr
	xdcTq73tAypCDd5JM4L/Y9wtlpTqCanapj8BG5pZIeT+kv5kWvLdDP876ec5yAMFsKze/m/A4gw
	2spUv91n/ZT777WjvYB4raS6Y3ED5IpfdoJ4ItRJZxfA4/DPL09FOrYBXXdWartRT6iUwok4ah5
	jB5rGL+hKcnutoWSkbI7BsC6ra4h/9W8snUydLs+Zod04G24khI2IphHwR+fZ07d+7BP6bIFwbm
	F9m+MzXTg49122hcudzgVjdiTzqZ/VzgF1gyURad022+pSY0Bsis8OQeTe0ig/04C/QqNbSEdZH
	8Ym7W7YDvYpLdExR60ux6mBLcl1HdRItGBIeTTlKQR63ylSkef9G+PtuGs4TpQPy4DOIYjQ3e9g
	D8pK25mmk5g8cuOnXvq5ktCoE29xaIIBRoi203EXfmnEiNSax7OOk0VfpTlYIs6OALexl0s6sor
	e+Bdf6bbrF1Or/iBk3cFGA5GgLeoSUmruxLNIBBUP1ve96QemLTWZbav+2f0IXr4hVczjkn4kMd
	yDyEHtrfNhLdjlhuJhPvMvYlKORAtF28AdKahVzhVQD/9CNHt8SDguSBC4Lvrj+Sf5rcnCKGM0n
	G3uPdXChhfmg==
X-Received: by 2002:a17:90b:53c8:b0:3b5:a3:442a with SMTP id 98e67ed59e1d1-3b5e0691245mr8533113a91.40.1796620348168;
        Sun, 06 Dec 2026 21:12:28 -0800 (PST)
Received: from [192.168.1.16] (host-127-24.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.24])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b6166af840sm6507188a91.2.2026.12.06.21.12.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 21:12:27 -0800 (PST)
Message-ID: <1fd5f6e4-f065-4bce-a6bd-9e8a5c2cee38@gmail.com>
Date: Sun, 6 Dec 2026 21:12:22 -0800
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
Subject: Re: [RFC net-next] ppp: remove BSD-Compress support
From: Ethan Nelson-Moore <enelsonmoore@gmail.com>
To: Qingfang Deng <qingfang.deng@linux.dev>,
 Russell King <linux@armlinux.org.uk>, Aaro Koskinen <aaro.koskinen@iki.fi>,
 Janusz Krzysztofik <jmkrzyszt@gmail.com>, Tony Lindgren <tony@atomide.com>,
 Andreas Kemnade <andreas@kemnade.info>, Kevin Hilman <khilman@baylibre.com>,
 Roger Quadros <rogerq@kernel.org>, Huacai Chen <chenhuacai@kernel.org>,
 WANG Xuerui <kernel@xen0n.name>, Geert Uytterhoeven <geert@linux-m68k.org>,
 Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
 Helge Deller <deller@gmx.de>, Madhavan Srinivasan <maddy@linux.ibm.com>,
 Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>,
 "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
 "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
 Shrikanth Hegde <sshegde@linux.ibm.com>, Heiko Carstens <hca@linux.ibm.com>,
 Vasily Gorbik <gor@linux.ibm.com>, Alexander Gordeev
 <agordeev@linux.ibm.com>, Christian Borntraeger <borntraeger@linux.ibm.com>,
 Sven Schnelle <svens@linux.ibm.com>,
 Yoshinori Sato <ysato@users.sourceforge.jp>, Rich Felker <dalias@libc.org>,
 John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
 "David S. Miller" <davem@davemloft.net>,
 Andreas Larsson <andreas@gaisler.com>, Andrew Lunn <andrew+netdev@lunn.ch>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>,
 Shuah Khan <shuah@kernel.org>, Linus Walleij <linusw@kernel.org>,
 Arnd Bergmann <arnd@arndb.de>, Nicolas Ferre <nicolas.ferre@microchip.com>,
 Alexandre Belloni <alexandre.belloni@bootlin.com>,
 Alexander Sverdlin <alexander.sverdlin@siemens.com>,
 Eric Biggers <ebiggers@kernel.org>, David Howells <dhowells@redhat.com>,
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 Herbert Xu <herbert@gondor.apana.org.au>,
 "Borislav Petkov (AMD)" <bp@alien8.de>,
 Nikolay Aleksandrov <razor@blackwall.org>,
 Andrew Morton <akpm@linux-foundation.org>,
 Ryota Sakamoto <sakamo.ryota@gmail.com>,
 Fernando Fernandez Mancera <fmancera@suse.de>,
 Paolo Pisati <p.pisati@gmail.com>, Kir Chou <note351@hotmail.com>,
 Jan Kara <jack@suse.cz>, "Jiri Slaby (SUSE)" <jirislaby@kernel.org>,
 Catalin Iacob <iacobcatalin@gmail.com>,
 Stephen Hemminger <stephen@networkplumber.org>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Jes Sorensen <jes@trained-monkey.org>,
 Mingyu Wang <25181214217@stu.xidian.edu.cn>,
 Carlos Bilbao <carlos.bilbao@kernel.org>,
 David Christensen <drc@linux.ibm.com>, Ard Biesheuvel <ardb@kernel.org>,
 Niklas Schnelle <schnelle@linux.ibm.com>, Mete Durlu <meted@linux.ibm.com>,
 Halil Pasic <pasic@linux.ibm.com>, Sabrina Dubroca <sd@queasysnail.net>,
 Julian Braha <julianbraha@gmail.com>, Breno Leitao <leitao@debian.org>,
 Taegu Ha <hataegu0826@gmail.com>, Norbert Szetei <norbert@doyensec.com>,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 linux-omap@vger.kernel.org, loongarch@lists.linux.dev,
 linux-m68k@lists.linux-m68k.org, linux-mips@vger.kernel.org,
 linux-parisc@vger.kernel.org, linuxppc-dev@lists.ozlabs.org,
 linux-s390@vger.kernel.org, linux-sh@vger.kernel.org,
 sparclinux@vger.kernel.org, netdev@vger.kernel.org,
 linux-ppp@vger.kernel.org, linux-kselftest@vger.kernel.org
Cc: Paul Mackerras <paulus@ozlabs.org>,
 Julius Bairaktaris <julius@bairaktaris.de>, Roman Smirnov
 <r.smirnov@omp.ru>, Sergey Shtylyov <s.shtylyov@omp.ru>,
 Linux Verification Center <lvc-project@linuxtesting.org>
References: <20261028063452.25812-1-qingfang.deng@linux.dev>
 <2247acb7-8f74-4e1f-83e9-ad5707808011@gmail.com>
Content-Language: en-US
In-Reply-To: <2247acb7-8f74-4e1f-83e9-ad5707808011@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/6/26 21:03, Ethan Nelson-Moore wrote:
> If you fix that (just replace it with "Deflate compression or MPPE 
> encryption"):
> Reviewed-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>

On second thought, that's confusing (MPPE uses the compressor framework, 
but adding it makes the sentence seem wrong). Just remove the list of 
compressors.

Ethan

