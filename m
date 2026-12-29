Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED0AF606A68B
	for <linuxppc-dev@archiver.kernel.org>; Tue, 29 Dec 2026 22:43:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b63d2Lel
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jzSsx3c9tz2ykX;
	Wed, 30 Dec 2026 09:43:33 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a00:1450:4864:20::535"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798584213;
	cv=none; b=he9pPzGYkk/kbPmolpRHEBKDtJYdVX3WhIgGjm8CIl+wz4kO/oZIsL1j4F8Gy4HiIEz+Kbu9t4gUQ/DN6F9iimmOjn0jDvyK14Mfc395McwesFQvor0GyhN6NBjuoI78iYCyKZfIgb9gh4t+17DiQ1aAoWDRFlbQro8Ux5Qs1Agpyo6g7J/IMPvDtx8AESR6ciQ9wjhNom6egDvU7gLWVBh8cHC8Xz/ko3BXPZPkuIF0+a+G5gacdoNSXtCDe8i8Pk7xADND4DULVIM9lKzROr90ZunTU2sg2F6PRBBAPR+D99SYUAoenFcmqpmONOlc9HHeznVqT3SPNk6j27PmRQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798584213; c=relaxed/relaxed;
	bh=NLmJ1rOPNWysRtHV+0DF0OtLWDcXXY2Aak+U5wiyZ0E=;
	h=From:To:Cc:Subject:Date:Message-Id:MIME-Version; b=SOZCgJdkXeQxOOpwwPKBEfAecA5UIg9rghUdVkk2L8O3z1zR92Hp2xripXXJfieym5wY9UrihKSp0Ane0NwyBR/h0l6/EXwK9MsAEZCB0qCBR7ZedHgSpScHySXWtdpbxe2tVgIBKALRUexy1PyNH7w0vRVALJh2v4Oep29pw61Qi/wzWoOK2afnqY3qRWYkYus/P/JAOXekMP5bavLlvBjLy5wSpLdc8NrMS+JScx8QDSZ/KFky6WzOkVCJABsniZRYTQaS3eiS3FLioTN4m+bZFxZXbCLgoFGdx+5mi5HdHhyNGtTGyCNfKLrjDl4sdyDpGOlyAUdOGrq2v4eGPQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b63d2Lel; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::535; helo=mail-ed1-x535.google.com; envelope-from=utkuerol71@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b63d2Lel;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2a00:1450:4864:20::535; helo=mail-ed1-x535.google.com; envelope-from=utkuerol71@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-ed1-x535.google.com (mail-ed1-x535.google.com [IPv6:2a00:1450:4864:20::535])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jzSsv6XHdz2yQn
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 30 Dec 2026 09:43:31 +1100 (AEDT)
Received: by mail-ed1-x535.google.com with SMTP id 4fb4d7f45d1cf-6de557d8bbcso2368824a12.2
        for <linuxppc-dev@lists.ozlabs.org>; Tue, 29 Dec 2026 14:43:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798584208; x=1799189008; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=NLmJ1rOPNWysRtHV+0DF0OtLWDcXXY2Aak+U5wiyZ0E=;
        b=b63d2LelkXB6lZZcvSQrL6Cn2zwAhQzrHJKaACq3t7PiBTK2ywUgbgioYdOyDscWAI
         nyWIXUV72iSkN/Le/hTugROIvSyZ35iTDGQa7D6JUfrviv01i31mzuy8MKkZr0cwmSrt
         /bB3xWi3QOL08exLKtFDagHcROdaPrP/XmY19eZb+OHHuHJMCyAhI5hYmYBwUNKWz0nX
         A/kaouea/oofQV5pr+eT8iloNZJsJ7NC6nBPT0wn+B+jt109S9Fk71OUGX8zpQd8ANZH
         YJTNrEQyhNWO0Y+07acwDYWUfj0Kt7DsFcwtAPcpmA3RcaIXCoihl48aQtpHdLJ1ccOg
         5foQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798584208; x=1799189008;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NLmJ1rOPNWysRtHV+0DF0OtLWDcXXY2Aak+U5wiyZ0E=;
        b=pl3sV9g3penZTGvkx5wMflhqGWnxHLK6tqRWKlsT3cPNye6x6udj9d5il6XZd/epmy
         1k6z/6OReVgVtUC+0HO7VXOz1l1oZmYJcpV7MnW5mnBNomiYJUdYy6K9GaCjRgYALzFy
         QyOr2htR4kmREAYvdlOqn5s0SJq3ocEqQKBpcz3U3AzEXoOhOdCY7RhRg8dm7YA12Rw4
         fipRH1NHdKw9g7SMPkLYUpb/QF2zZbUmEJeUwbn2/VZXQgCUPqkaRyFVD3ZDU93S7r1O
         +dTjfZvtmv8QhWObsWbA4+YAM5/X05Ym72cMjXC1QjpRwVURSxmH/iMX8VC2HrHEDozg
         8rtw==
X-Forwarded-Encrypted: i=1; AL+hErFRgKTaqmhhzC0OAHXiO5Mjx0P6zVhfbte01+HJ7QWe+k3Ffpy3cl+xUcKQun2AHCChZ/9MbKNnLpD/M+U=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uE8tjZL5BeueJPu2z/PPgizQdDDO6FSWzMDvc5eW9RBF48FB38w
	Rn3rI0/V8R4QzQsCE2JBiEaHbABWfNPROyK8g/EZ0xSpZ8ZVhekbm7hM
X-Gm-Gg: AZFdTZdplgsZ0VB3YujrzBJyxcoguCPsfJVSEsv4nGO1XhZe6C2COPcqQqTSTbSJiaG
	bf8OnIgl5HO+dsTYmFXs9zA9LqTq4WP5mYLM633Djegt+WS7EusFuy6Oo4Frq8TDs13K7pEZWaz
	H9cuHews9xl75mO9EkwKRt/lLxDXFeoNhENj7w2gfs6pG2g0iT6vqcBwr0A4L9LkU5mgN8re+3Y
	0o4xGfhE2CGESJf4+QvQjr8LOP+Qn/Grl1jQHqsuS7BM6G4jjgwwAMTnUsFLDszhBV1bfn9Kohq
	084fssothz1mO67jT/df9Pj9ddvaOWw/Xjj1SRWHIvYMmL82JOswbywtae7BwQl3ln0sDsSVhLw
	JN55MwMWFjOvIrAjk90zN/ZWAfxfT5g5EhgIVt/rFCscD8BdLoxj7S8isPXto/1couxYmF+BJZs
	z8bOMvFZGoECn73pA0wUq770c65O6+GG+yvPuKYpDX1nXABGoxMv9WEVRBXEgOJs01BACgLepyl
	pwII4e4OG3nVk6SmbYbW0SxoA0UdRw6OfVTGky8UD5HljsmvUOMjomJ/YDscntNz1hzax+Lib9c
	B2/eWqaiiTYHtgbU6lRWSdfmPjA8hVkJ7busQoXS+HAxdbFB4A7w7eqPsaMh8QLvtR6Ni8UAATn
	tMInd4ujgMegBpE5zYDiNUPOVVVwj0/owciXQVeP7i0b62HZL1xKACJr4q8LgSx+fPYhJLLqcq1
	i8FBfsEtvCQGplYDZuKZnjgtlQ1g4hOmVDy9tla7eM
X-Received: by 2002:a05:6402:3716:b0:6d6:47d9:40e0 with SMTP id 4fb4d7f45d1cf-6d647d942a4mr9185482a12.15.1798584208446;
        Tue, 29 Dec 2026 14:43:28 -0800 (PST)
Received: from DESKTOP-NFZVUTU.localdomain ([176.240.168.105])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d02e5279d1sm8084924a12.25.2026.12.29.14.43.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 14:43:27 -0800 (PST)
From: Utku Erol <utkuerol71@gmail.com>
To: ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	hbathini@linux.ibm.com,
	chleroy@kernel.org,
	naveen@kernel.org
Cc: martin.lau@linux.dev,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	ihor.solodrai@linux.dev,
	bpf@vger.kernel.org,
	maddy@linux.ibm.com,
	mpe@ellerman.id.au,
	npiggin@gmail.com,
	ritesh.list@gmail.com,
	sshegde@linux.ibm.com,
	linuxppc-dev@lists.ozlabs.org,
	Utku Erol <utkuerol71@gmail.com>
Subject: [PATCH bpf 0/3] bpf, powerpc: Fix three more PPC32 JIT miscompilations
Date: Wed, 30 Dec 2026 01:43:20 +0300
Message-Id: <20261229224323.1656722-1-utkuerol71@gmail.com>
X-Mailer: git-send-email 2.34.1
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Three fixes for the powerpc32 BPF JIT, found by differential testing of the
JIT against the interpreter under QEMU:

 - Patch 1: division and modulo by a constant use the wrong kind of shift
   and the wrong rounding. The result of the unsigned division can be
   outside of the range that the verifier tracks.
 - Patch 2: 64-bit right shifts by register overwrite the shift count when
   dst and src are the same register.
 - Patch 3: sign-extending loads leave a stale high word. The
   BPF_PROBE_MEMSX path was not tested.

These are independent of my v3 series that removes the MOV folding and masks
the count of 32-bit shifts. The two series apply in either order. The tests
were run with both applied.

base-commit: 204d9a62039b78714199e4e77b03d07618af1f3e

