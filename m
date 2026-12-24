Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 739A5606A33E
	for <linuxppc-dev@archiver.kernel.org>; Thu, 24 Dec 2026 10:54:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c8E2wdUi
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jw5NY0nb6z30DH;
	Thu, 24 Dec 2026 21:54:53 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a00:1450:4864:20::433"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798109693;
	cv=none; b=kpNK9K6SDPt3E2dEacMYycqKAcG5xf1Cwq9Xkcm8bofR1UxgW3Sni8CZYWnsFnDi0Hr+T0BBmmcCgAxiyzphe1hr1DME+HSs6mTwwnGWiXY/qGNerCv7fJkKJ0//0D12f+5icS4KjNUReMlsBJW3eafEVskvDOu0U/j7YbuMVTNazv2xKco/lyKfcihw1A+Kf0Rk6Avg1rXKG4KDugcCsBctf9a4uPnpa8hufzHsSEb75YHwuQkUN54IDywPBk1FFBrw/IV5j9rfsnz2QZRqIrq1j2yROe0NkSwPYQByAxH9GSNA2Gr5WwOIy4DGxmoNhvMHbHn21NpjYvR0ZTS9XQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798109693; c=relaxed/relaxed;
	bh=vsdOFEWnGFPVN2yI2Ew1r1Gu4ElRQSDHUPeG0s9+ozs=;
	h=Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type; b=DulUOureQHDwQZXrGmI7nRIvSoDXvwGJzAfcyt8GZOnSZ0u7a9fltoFVnQAynOIJ2HLAcxXkOcWthuezVxseYhslPDjVPZwmFgs5SXaSONui/MJj88drr9hqryTO5H4PKhb9F0Kr2HW5R9sBO7pGq0nQbzOt3pko8ZQEABYxj6iPJoWYSjJsxWIAth74EKF+GorJiyVqXjO9luCxQ2lWRWOqfICxqR6BEj7rTukRB8NrsxYSN5di0pSsUoXr5Tz1sQ/p9OaMFkkNv3VkW2eO1q/7iFM3BqEUzG/ADzsVokvO0s3noJJiOytgaAJOOgbOTZvEVIeOi9DYyxrh9CrYcA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c8E2wdUi; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::433; helo=mail-wr1-x433.google.com; envelope-from=david.laight.linux@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c8E2wdUi;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2a00:1450:4864:20::433; helo=mail-wr1-x433.google.com; envelope-from=david.laight.linux@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-wr1-x433.google.com (mail-wr1-x433.google.com [IPv6:2a00:1450:4864:20::433])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jw5NW3zJyz2ybK
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 24 Dec 2026 21:54:51 +1100 (AEDT)
Received: by mail-wr1-x433.google.com with SMTP id ffacd0b85a97d-4f14dee8137so481840f8f.0
        for <linuxppc-dev@lists.ozlabs.org>; Thu, 24 Dec 2026 02:54:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798109687; x=1798714487; darn=lists.ozlabs.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vsdOFEWnGFPVN2yI2Ew1r1Gu4ElRQSDHUPeG0s9+ozs=;
        b=c8E2wdUiBhk6aAZ+ZfT1dpBqO8dAmEAXiO4dhgBdYthm61uXWxqu9SV/+m50HuUFJZ
         9PbMTBX+PddldVTD1RfZyxU1U1vFC/HMxdkl1kLqQRhQ7tL2QhlZGNKyqN8C30KDENXc
         /yBA4XQSk1NZ5RULAOx3RyEvZT2gQrNXi+vRXElvIqmfMd6l7/v02jfq0UNH6wB3lNPJ
         ACp3AWgLYqmuheCtopRC3hA8jktmAtTkrbp/hJHQnd+ZbUgaiYP+NlNFUjlQdbIzL1GN
         Ls8Ivtpq5plJq3/Xch7qpGpN5+vnV/g47QCn0lHzNeY3WyadvdE3DtHOSnaYJHQdmVYt
         yf4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798109687; x=1798714487;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vsdOFEWnGFPVN2yI2Ew1r1Gu4ElRQSDHUPeG0s9+ozs=;
        b=iVazYVvGU+YSORfEuRP/WhBRWoh8Fqa3Apzj3+uYXiSph0mxZ0qlldMur5I6PRtiSr
         YKCYDPdTgN0mIwUlVRSbDBQvA5lZ2vjXrzmDEXNYWriwN9E2Vz33gk+knAz7eaOpcllK
         B6TNs6jfondXPzv1pHhhNNtghxFsHcfpsnsvykcWf+ARH9JiaXEERiAmVmcc3ugc/Dmr
         Nw8dGKxyAygjr60mIGvCHPXg1Nnmld9yPIGr7EC9Jtq5GVmaGYVlG8Kox3fvuoBnF5vh
         DTGyG+tuhYwoLOz9VJ/on/gBSJSQUZsZN/ol4rIWAsG33dZ60HEvXuFiH63PLhMEXT+M
         gGgw==
X-Forwarded-Encrypted: i=1; AL+hErFK2hHTueMyM/CozYXNUPTWjIcg04lZb9eduVpamihyqCe+4ewEuQf/ZNtujfCoT8HZyMz2Ew87hlzrJ3k=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uGwZ2RQAcCJAfNXJvNF1q9ULwM999vK4Rya2ey1kfSvDig2KETg
	cmDya1FSwEMNCI0RR/2hHXIJWiXnFBBTvDdB4t/CrnYs7ElCfwwssbx7
X-Gm-Gg: AZFdTZepYn3zN3Wh7duorK/ryD9qAJBslXpVOKf+OGEB5yqxc4VDn2C4JWF1zZNEwbf
	//oTF71WGjbjZt1iso6AGJt8Ig8fpSZtA8kt6zu2MBNaVN5BXuv42fKQrZt5cz5FerC91pTHtnA
	yaqDuhVHP6b1Q5Xj0y/mV08UArT3ibw4E+r7pNuozZZkJCRu6n1XXITE4pRfT3UtWD5puIyuRRY
	mZWap0oUFuykJd8gpKbfMAhXi0Ra+4hi2eusRZmbU2yE04MHSQXQOixjirTeajYmvGD46uZkSt3
	CSx6sTlCwqufxDiPtkvUyQvzquH5TfXTkrR/0RHsGHNd8RFTqXrVPKd9ZBFhP0suWY4Hoe+BmB4
	h3py6IiQM/1EmfYgnPNjknzLEz6dL3VuVlGs8ap424ZLzg0s7KF93jM/Na87pMaZrjJcH8rTpoo
	O9e5ENKbKLkorZTz6yfHTuXtvUiP2cyUd2UvM1TSmc3TDtz6a0DRGb2yQ5fxXsiH6zT1DBV+qWu
	onP4i/pgXoI5VqfSIyCve5ICpL0ZeIHbj3XNahPzRpQxP9+E7pUPnXVzhHja7w2ghscUtwZi8vO
	pkepzCcGDtie6wiWQKt1BspKe39k+UYXm9osei6kx2FC35W0MKujZbjswBlAjVNRMtDk7B8V/aI
	3XOeo
X-Received: by 2002:a05:6000:1844:b0:4ef:efd7:bb82 with SMTP id ffacd0b85a97d-4f00dee9093mr14751176f8f.28.1798109686642;
        Thu, 24 Dec 2026 02:54:46 -0800 (PST)
Received: from pumpkin (host-92-21-235-9.as13285.net. [92.21.235.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee0f4612fsm37609446f8f.9.2026.12.24.02.54.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 02:54:46 -0800 (PST)
Date: Thu, 24 Dec 2026 10:54:45 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Trung =?UTF-8?B?TMOq?= <8@tle.id.au>
Cc: Madhavan Srinivasan <maddy@linux.ibm.com>, Michael Ellerman
 <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>, Christophe Leroy
 <chleroy@kernel.org>, linuxppc-dev@lists.ozlabs.org,
 linux-kernel@vger.kernel.org, Ritesh Harjani <ritesh.list@gmail.com>,
 Shrikanth Hegde <sshegde@linux.ibm.com>, Arnd Bergmann <arnd@arndb.de>,
 Segher Boessenkool <segher@kernel.crashing.org>, Julian Vetter
 <julian@outer-limits.org>, Madalin Bucur <madalin.bucur@nxp.com>, Sean
 Anderson <sean.anderson@linux.dev>, Andrew Donnellan
 <andrew+kernel@donnellan.id.au>
Subject: Re: [PATCH 0/2] powerpc/io: Speed up the I/O block operations
Message-ID: <20261224105445.471e65be@pumpkin>
In-Reply-To: <20261221232105.3275-1-8@tle.id.au>
References: <20261221232105.3275-1-8@tle.id.au>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Spam-Status: No, score=-4.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_2 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 22 Dec 2026 10:21:03 +1100
Trung L=C3=AA <8@tle.id.au> wrote:

> _memcpy_fromio() reads the device four bytes at a time and executes an
> eieio after every read. On a POWER9 with a Radeon RX 6600 that makes one
> memcpy_fromio() of 32 MiB, which amdgpu does while probing the card,
> take 12 seconds of the boot. The same copy takes 58 seconds once the
> desktop is running.
>=20
> Patch 1 makes the three block operations use machine word accesses.
> This alone halves the time during probe (12.22 s -> 6.11 s).

Does unrolling the main loop once make any difference?
(It may not if the 'out-of-order' hardware makes everything stall
on the slow IO reads.)

IIRC some ppc have a lq instruction (that loads 2 registers).
Using that might double the speed again if it uses 16 byte TLP
for PCIe reads.
The little ppc I used had a dma controller associated with the PCIe
master interface that generated 128 byte TLP. Spinning waiting for
that to perform transfers was the only way to get sane throughput.

David
=20

