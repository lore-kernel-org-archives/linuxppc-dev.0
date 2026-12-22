Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C4AD606A31A
	for <linuxppc-dev@archiver.kernel.org>; Tue, 22 Dec 2026 22:14:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=SuHEyTSB
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jv8Yh0fRQz3bh4;
	Wed, 23 Dec 2026 09:14:32 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::636"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797977671;
	cv=none; b=JIMe87sz24H1wUMfyNKpePYN+V8/A/51oCgIvIOfgOPPUDXGqImSmhkOtiOKAK2ssmDxrwSBv8bsrzTiRd+sQZAJTmCOCXt3mj4/8SHbz8hQIZLoakiWRJmvIBtqxfOpVB6/KhN3niHwldQwvHj/hsONmedAj1I6OclYVrcKJdkX0HwmEceKUvcrlS4fBfI/c4Y+F+2QjqYUN1NHQ4s+h9GCJBEEBA0r3SpOoy7IP6yY5wbQtOHsLEj07G3lKvLF6KydJITstl67s7rsxeAqSxR/tCldarh08sF4UG2SUOT2sNQqVGeegNEM887mnmeF8qncfYa/yBMnNF4bpC5aLQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797977671; c=relaxed/relaxed;
	bh=t2aHvh/CtE/KhutBgVM1pwskvXwSznThBLgwgvrvCyc=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=cgbJQob1RahofXpQhMnjA6Thqhd1btd4uWl1aqfHYWG5Bk6OjD3eZoH5RiSwH+LuRTJDWFE8W8HIdxnwcX7lFk6CQELkvotILOD6f+vbNSH3B90ZiHE8P7VFRdR74YG16WJIMYtKMeWH4BWueQgeOmfzNVkNYXySp+POTumnyZppq3hi/vmkYGw6XEfDJ8u2UEmffxaThwPvFxfi9gZUc4V7hmUJZZqKJsjbchZWnwLT+nOSI/0Ck8Df6pjlfr2cLqjBfeNRIg8/Im494nL4itM91aD30n3Qn19njkSdAL0YArAVnwvz26fgcyliX1TwNkiQ5UZjwpDBLd5zDkURkQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=tle.id.au; dkim=pass (2048-bit key; unprotected) header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=SuHEyTSB; dkim-atps=neutral; spf=none (client-ip=2607:f8b0:4864:20::636; helo=mail-pl1-x636.google.com; envelope-from=8@tle.id.au; receiver=lists.ozlabs.org) smtp.mailfrom=tle.id.au
Authentication-Results: lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=tle.id.au
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=SuHEyTSB;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=none (no SPF record) smtp.mailfrom=tle.id.au (client-ip=2607:f8b0:4864:20::636; helo=mail-pl1-x636.google.com; envelope-from=8@tle.id.au; receiver=lists.ozlabs.org)
Received: from mail-pl1-x636.google.com (mail-pl1-x636.google.com [IPv6:2607:f8b0:4864:20::636])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jv8Yf3b9rz3bgx
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 23 Dec 2026 09:14:30 +1100 (AEDT)
Received: by mail-pl1-x636.google.com with SMTP id d9443c01a7336-2f723cd65f8so7948175ad.0
        for <linuxppc-dev@lists.ozlabs.org>; Tue, 22 Dec 2026 14:14:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tle.id.au; s=google; t=1797977668; x=1798582468; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=t2aHvh/CtE/KhutBgVM1pwskvXwSznThBLgwgvrvCyc=;
        b=SuHEyTSBdTZlvxekf04OVLpMVvYE1A41e4DvrZrsklnu2ofZ6JFQqFLGJpNR+bNL4M
         EZ5Cb3CJpv1qUezsj5dCBEOF5fx6lsQpe+03j0+dTSu+3pNBJKKpjIgpSzfoR7r1VUWg
         l177MSkR0pYuuulg+MEn9xW7DQXuBR9sY5uTUEiTpzwey0AZ0p9+7p78rNG0la/7RWnM
         6k9szQM2AnIc3QEwBZvIiCVPWTm7BkpSM7XibYPYwdTlP44xmm9epeVMbw9s0p7bpv5r
         ZOy98XAjRtTm5PdNBL0fzePji415aH6kFDL75iNd2vRJicy+FU2MejVp/USo41RZfQ8l
         vR1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797977668; x=1798582468;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=t2aHvh/CtE/KhutBgVM1pwskvXwSznThBLgwgvrvCyc=;
        b=0cxYSqhYvcujLxhiKSnSd2IFt4opS6BrL5e0wVIGKGab+Js0fAF7JUAXDIXAWJTsu0
         E9il9jHsQAwRMLr73W40gn8a0KT4IaYh2DRESPh9Ztzl/l75FAcsZXS61VdIUzWZcJVC
         jRD780QSSPB0Tjd4q3xzNTrby0ZaqAulbfHRqjKkzP/Yi6QyoGnLcj4ZB8kf13vbUjZ2
         loEY900iN0OIwHQd6iq/Mwe+yGS+9aGOX/FVw/+aU8p++tUl1ocxqRpVnxaqe9vEEwkA
         KzBywx0ImdBKeThfwvyUp1NOM3uy/q586O3bUCy2DkY9M/ZYtDyEWoCQ8Kuht7g37qXx
         hCRg==
X-Forwarded-Encrypted: i=1; AL+hErG4D6XD12Ir/5tfp8oguGOn0NLwdiqjfwxplDdssxlolwllugYTiqDHLF7PHnKnnuh1j1ewhR8kNdGwOl0=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uGFtRkYhgWqyH6J8e71AM2vGoQDdfMpDvxTiIqUpfZfP7DVameE
	lTRY2BUQ6jqufhjq0wXZCeQklOY0EwNY9R/EgQV3PvWA2IHwTZX1SLLejacrHWELGGQ=
X-Gm-Gg: AZFdTZctW7004utHZHz328tQ2CAh4UkpCpKYurQfQdcxJ/0oJ9xcI7I026VWaQuJyhC
	TBeMs8HGMPHzehbFSazwlfM9HIUZm4quPHleE6QUOp1fxV9+R42fro4MLC0fDLkd1DNM1TjR93f
	aPSSxpVwUPEnFCvJgvoYLhIvCqZyh0qgGnaEM7DCEJSHRSTS1QDf23F6a7RDyRosKnIpqjQTAF5
	ytuLx+dZPi35nVS4dlTApkJ6jYos9wJ82uv4+JYneiJ0opsronkskx2X0YWM+BjHr9+UYu8kyrU
	LXusupjIwPTEoJcwCKvfXHs9BqCthQlXBN6r2tPzZHJHJw7AaJl0A+QVmnnhVcOIN9vT6PyQODf
	3k+9Jk2EaIZ544fRcx/1lLxnUOd8wh3e0yZhYGvsq2Ir4onrtM+zHjnBWjBMJn1F8w0hby4c4Br
	pN/rhBy9IZ0uL1PFssRJEDAQWoiZIt29i2LUayzYx0MhL5pTu2r8VF/lqzvE9nIjavlR89hVbv7
	wrQzt4iHIA3aH0Q2zqvMrZg6fFeDp0qzIqAUMIace7bBRh/aRYPfobjQUEzpejwG3T9HwGq9Y5j
	8X3H4VXbDmrmQ+yog1nG188BBffUH6VTnQ6n9EUOkT+QIU4jJOMn7FZoiatlh+wG1vx9mbt9qyO
	oxOUBDq2PsTTTJJyuUBtotV2y7fz13/5hcsQTP3vZR0/6PgrSJOwo08wMpCis4C75Q+z7gTetl/
	HiwjIcozuyTdo6ewA=
X-Received: by 2002:a17:902:e746:b0:2f1:4a3:253f with SMTP id d9443c01a7336-2f7659e9d43mr31099715ad.31.1797977667780;
        Tue, 22 Dec 2026 14:14:27 -0800 (PST)
Received: from MacBookPro.lan (2403-4800-34cf-9200-a4e5-8a22-4475-4a35.sta.dodo.net.au. [2403:4800:34cf:9200:a4e5:8a22:4475:4a35])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f712e37061sm62775355ad.16.2026.12.22.14.14.22
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 14:14:27 -0800 (PST)
From: =?UTF-8?q?Trung=20L=C3=AA?= <8@tle.id.au>
To: Arnd Bergmann <arnd@arndb.de>,
	Christophe Leroy <chleroy@kernel.org>
Cc: Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	linuxppc-dev@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	Ritesh Harjani <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Segher Boessenkool <segher@kernel.crashing.org>,
	Julian Vetter <julian@outer-limits.org>,
	Madalin Bucur <madalin.bucur@nxp.com>,
	Sean Anderson <sean.anderson@linux.dev>,
	Andrew Donnellan <andrew+kernel@donnellan.id.au>,
	=?UTF-8?q?Trung=20L=C3=AA?= <8@tle.id.au>
Subject: Re: [PATCH 1/2] powerpc/io: Use machine word accesses in the I/O block operations
Date: Wed, 23 Dec 2026 09:14:17 +1100
Message-ID: <20261222221417.35206-1-8@tle.id.au>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <f32dbfd8-f1f2-4f79-96c8-c68cb56f3420@app.fastmail.com>
References: <f32dbfd8-f1f2-4f79-96c8-c68cb56f3420@app.fastmail.com>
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
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 22, 2026, Arnd Bergmann wrote:
> On Tue, Dec 22, 2026, at 20:44, Christophe Leroy (CS GROUP) wrote:
>> According to kernel documentation, memcpy_fromio() are guarantied to
>> copy data in order, see
>> https://www.kernel.org/doc/html/latest/driver-api/device-io.html
>>
>> So, unless we can make sure that this function is only used with guarded
>> memory, the eieio is needed to ensure ordering, no ?
>
> - using ioremap() and memcpy_{from,to}io(), you get guarded (powerpc)
>   or device (arm) memory and the accesses are strictly ordered
>   internally and no write-combining or prefetching.
> - using ioremap_wc(), you get a non-guarded (powerpc) or normal
>   uncached (arm) mapping, and you get the write-combining you
>   asked for.

Thanks both. If I put the two together, what is left open is one
question about the architecture, which I cannot answer: on powerpc, are
accesses to a guarded mapping made in program order without an eieio
between them?

If they are, the eieio in _memcpy_fromio() is not needed for ioremap().
For ioremap_wc() the order is not promised, and as I read the
description of eieio it would not give one there anyway, since it
orders loads and stores to storage that is caching inhibited and
guarded. Then patch 2 is right.

If they are not, patch 2 is wrong, and _memcpy_toio() and _memset_io()
have the same problem today: they have no eieio between their stores,
only the mb() at each end.

One data point, for what it is worth: the eieio after each read costs
the same on an ioremap() and an ioremap_wc() mapping of the same BAR.

So that patch 1 does not wait for this, I will send it alone as v2. It
keeps every barrier the code has now, the eieio after each read
included, and only changes the access width. v2 also fixes a problem I
found in v1: a block that starts or ends half way through a 64-bit word
was accessed in single bytes there, where the current code uses a
4-byte access. I will send patch 2 again, on its own, if the answer to
the question above is that the eieio can go.

Christophe, about twi/isync: understood, thanks. It is the sync in
front of the access that I meant.

Trung

