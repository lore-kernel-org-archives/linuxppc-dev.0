Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6BD4606A31F
	for <linuxppc-dev@archiver.kernel.org>; Sat,  2 Jan 2027 07:39:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=KKr9LEY2
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4k1Xd94QRyz3bqZ;
	Sat, 02 Jan 2027 18:39:41 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::629"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798875581;
	cv=none; b=BRCxaIFbOcS6CXK7MAe2IgpngM3oVqZ55Nbc4lYhL74rniUgxpG5WN0nlldwPd29EXDkJrWL/+yAj0UknWYssncfns13xDHD6RKzak5FEBk1RXLGz91sYHIu0hUVO2gJdFJJynW4GuIcI1rtoZIa+2zGS8gGxZ99lki+V9rTt3b7fgCVCh9yY2v4i+BPepC1dTZu9oM31JEjucRUYuJ4wM1BBCMCHc5Ozg10bBZ/Cv6CC2mDwTcOLMKNteD63I4NT0s7C8r8Kp5ulXSM/le0byy91rxh0JnsJbYrZCjJ+7QsuDmLNva2GUx9ItcrlJWqSM8Dk1OOD9VoJu3veigA3g==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798875581; c=relaxed/relaxed;
	bh=rL0BpggMDZFC0uTFryaugEo8Obq9CUJrCF3d3g0i6T4=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=VfEZc8OxLrlW3MkKrwVqTfCdx2pmpIHqhuh+YDX643DuTfG7EnXUw/Z0NeQafT/+Zltq+lS2lfWOgoYmoXrUhXm7UJF5NuXp3v3jENevoAjgmn0wDz48iPJQ6ivq0YuRLJVldrGGzLAw/g33x4K+3w/y3ytvijKrtZ/Ui6f1Ejcd3rb8dgXdVZejnrLYFHH+n3nAagIsbkKgYeAV0djRRgpIoIS7r8rnVq+GxDche8a45mfjAbRFPxJzD+ETvprDV2hcX9IJlySmPrUo3ptMCAGBvqAuSvZ+ssgEFVuin9WSe9W+pBBKBbs4SMnwzbuIxmaNA7pVpyhL+8RHdVb/Ug==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=tle.id.au; dkim=pass (2048-bit key; unprotected) header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=KKr9LEY2; dkim-atps=neutral; spf=none (client-ip=2607:f8b0:4864:20::629; helo=mail-pl1-x629.google.com; envelope-from=8@tle.id.au; receiver=lists.ozlabs.org) smtp.mailfrom=tle.id.au
Authentication-Results: lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=tle.id.au
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=KKr9LEY2;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=none (no SPF record) smtp.mailfrom=tle.id.au (client-ip=2607:f8b0:4864:20::629; helo=mail-pl1-x629.google.com; envelope-from=8@tle.id.au; receiver=lists.ozlabs.org)
Received: from mail-pl1-x629.google.com (mail-pl1-x629.google.com [IPv6:2607:f8b0:4864:20::629])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4k1Xd8622sz3bqV
	for <linuxppc-dev@lists.ozlabs.org>; Sat, 02 Jan 2027 18:39:40 +1100 (AEDT)
Received: by mail-pl1-x629.google.com with SMTP id d9443c01a7336-2f715bcb8fcso53755455ad.0
        for <linuxppc-dev@lists.ozlabs.org>; Fri, 01 Jan 2027 23:39:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tle.id.au; s=google; t=1798875578; x=1799480378; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rL0BpggMDZFC0uTFryaugEo8Obq9CUJrCF3d3g0i6T4=;
        b=KKr9LEY2/P1OX90IQXIiS5wTfbo9MJs56+1oclPSyNSQetkzbFmMs4gcK93gBxY7cs
         INoKRbE8kEu9pWm9SmaHzQ8KaFiUuHoMJaVTwquDjUvFQBssO03uEqj22aTSy0Y5dTyi
         9VjEEA1K1H3GAmIpu2XFuhKFTua/lrADFsWAtwNmOV2ssDmlqOxLvLp4tiM17J3RZ69s
         B+Kid66lNeS304TZlb6XBSANwOwY9Ykkp0+8tmI0rboe8dufBfyx/sIHyT+VBCPUmKBJ
         cat57aBapj630wUIebf3n1Nxv/ByRWPoJouJ37QXd5vKyivbpTjCCLiVRSzyxVXZzyMB
         h4WA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798875578; x=1799480378;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rL0BpggMDZFC0uTFryaugEo8Obq9CUJrCF3d3g0i6T4=;
        b=S3mNZUxHlj4rFAcPdviLwj1CoBmg9XtXWbXzmAujSt4n4DyFJ++VhTQXIEL+LnAQ4n
         tEVdzRI8xHSnkCJW1vDn3j1jfZ3ShYGnSkKaOXE+BV/YzPn/nZ33JfruJ/EFlA578co7
         6ow0oovYids4xtv3abE+hu5b63VkYrTyiK8rXGdSgJZFNDmf3I3rm747211NBPAS3s0H
         oLlQDWxd0FEMhylTid4k3vdDbqRSz+jOLuSGHKq9/9RE35i4F9S2b+Tv2ef3ZnuJibLu
         V/LdI26JoJNPbhj/sJySnyM0utw0EEg2dLj6ySOh8DK8aBSzxU+Ex8vaUbUs+qacKXVT
         +qcQ==
X-Gm-Message-State: AB4q+uHNzhcvH/kUZz1iYF0Xl93APbF/q23cNLNA2CSLPUQWyS/JMF2h
	iHQnER3Bor7v+0drBSTryYr2/c9vbpsUl+XN7XUsfJip62DeEmFQXVg6XSWEcC9U0Q7m6sLkUj8
	H3EPnhuY8GA==
X-Gm-Gg: AZFdTZcyOwNHGpG+XwmftreiVmrbEr13qtUJrzar70KfEnyUCG/plh0agSaILzxta+7
	/kfHnVuA+HYUWYnBcR+bZcQL5ViWEthVs9iVEioPyI0P10qXewjukZ7kczvOlLosAX+uvfzghCw
	WrjVzO/1hablrz5XssbqGKG5qVY/Xr5IdMnSo+S0QZ2Nn7xx43b+YaEYDRdo+jBDRjqt6JFkYdZ
	wpUdXo/DebzHzhbnV0Odv822bb33zyj1yNIphCx+mLYS1qEjK8ryxxjl0PAw/BaAU9SFycuv+jx
	Yc8wBxVUciLQ4DXXSfB0WmS6ZZ4HI8baz3u1/frbq2xVwyV//NnK1yzF9qCb2HcIpSO4wHOoNAF
	Jqb7hA9KaHB1xTIT5qZd/RqM7yaWVtfchvbEus8e5JPY4t9Uvkay15JAneaRupUzWnD2VQpejW6
	ehnhhor9dcxcMaxUEcHNsUhHbBQeIcX0mtF4fyMCzflphI8U9GlxdsGqLztnZfuwr17OVjTsQmD
	kE0btnlDzh9u5VV7Qal92BKbF2kItyxm5gb9sE1xd2ZMBbPOjjbEoS6IgvZL9OCKpXM3Kj51A64
	zcZJB69t7ZbUNiklFlEoNXDfK6wHrx8I7burgdTApmSOA3Ba+fBrSc2eNgIe+fg5XXOdW5Jl/xQ
	Mf2gb0sGhCPIAkOcu78ktI2eHeJeJeQMOVHlkArO/QTpLoYHJcPGYFGwtXUjnC/EYA6piyU1A50
	FzbSiCj7uQzOh4kec=
X-Received: by 2002:a17:902:cf12:b0:2e4:b37a:d577 with SMTP id d9443c01a7336-2f77232b551mr281032785ad.43.1798875578473;
        Fri, 01 Jan 2027 23:39:38 -0800 (PST)
Received: from MacBookPro.lan (2403-4800-34cf-9200-20fc-6b41-4b2f-ea98.sta.dodo.net.au. [2403:4800:34cf:9200:20fc:6b41:4b2f:ea98])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f8a06d0f84sm42235355ad.71.2027.01.01.23.39.35
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 01 Jan 2027 23:39:38 -0800 (PST)
From: =?UTF-8?q?Trung=20L=C3=AA?= <8@tle.id.au>
To: linuxppc-dev@lists.ozlabs.org
Cc: Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	=?UTF-8?q?Trung=20L=C3=AA?= <8@tle.id.au>
Subject: Re: [PATCH 0/6] powerpc/swsusp: Resume from hibernation in a radix pseries guest
Date: Sat,  2 Jan 2027 18:39:30 +1100
Message-ID: <20270102073930.32328-1-8@tle.id.au>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261222230445.35663-1-8@tle.id.au>
References: <20261222230445.35663-1-8@tle.id.au>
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A note on what this series does not do, which I should have looked at
before sending it: a guest with the hash MMU (disable_radix) does not
resume reliably, with or without it.

In QEMU, with the series applied, a hash guest with an NVMe disk, an
e1000e and a USB disk resumed with its devices working in 25 of 32 runs
under TCG and in 15 of 16 under KVM on a POWER9 host. The others take
machine checks in the e1000e or lose it. With KFENCE enabled it resumed
in none of 8 runs under TCG and none of 4 under KVM.

The hash table of a guest is the hypervisor's and is not in the image,
so after a resume it still has the entries of the kernel that loaded the
image. Nothing in the series removes those.

I have four patches on top of this series that deal with it, and with
them the guest resumed in every run, with KFENCE and without, as long
as it has 1 TB segments. They read the whole hash table with interrupts
off, which I am not happy with, and I have only run them in QEMU. I
will send them as an RFC once this series has been looked at, or now if
anyone would rather see them first.

None of this changes a radix guest, which is what the series was
tested with.

Trung

