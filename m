Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA36F606A31F
	for <linuxppc-dev@archiver.kernel.org>; Wed, 16 Dec 2026 09:26:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=WNc1k/iw
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jq7ny1Sm7z3cNB;
	Wed, 16 Dec 2026 20:26:14 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::1330"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797413174;
	cv=none; b=AtJN5hkQwiq312cmdU5Xnz1T0WRjJXDCgtNh3Y7NPHfKaGL19R63uM106zuKexS56hczhbPCSyY34BWoJ1T3FJPb1ZO+AJA/6uTBF2nMKpTxJ05dkvQM+DJ7OuTfgSJrQ+a54p/x1pPa9ye9JTPJH2EgrU32fxaklaP/UYFXseSkZP0A51/JpYN6PYTljJXGJhL+di43WmgTJLDGnBIJLDVOVulQSdxbjzrEQT2NOLGF0z5NKmTHRkpSR34YddkYR6qF6JeuY8/KzgrHfHCUqhPD6793JpaF7sBB14dlGxD8dK7rx200MHc/9ti4+YxEdblAzpxtrD77gxVHD4b3wg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797413174; c=relaxed/relaxed;
	bh=/Hcy8oZRTgPiRKI3UXSCJmLYQdIjpYYzp8byuJRR8Kw=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=hsKHLHHeUf6Pkskj+YWbDe4gPMVeeKBHO64d8yNnvukKx9b8wH3ZBuygBwXJ1D0dJB3aXEDTx6bBkBM4HYnR4nHAgShvej4in0fLfy4G5MaVTOoQ7xpgsjkj1n0PajHrSabh9SCiYyoUBaAHzT38gkxtFjNIk0ipTkSwZYx/BFXPtP09Oz7ymwkeRCxL/PoV5E+6sBuJ4L9WMH0rtDPWpWqnKYmflDoLr+1ueQJi6xrcxoHxjeqZHtPKDApq1BKN2wPu0SEx/rhxWFKxI7CNrzKFQrzzpmZ2Qq6Czk9K354Vj2JQ8zBOfP3ummB/R+UGNk3S1q7vaNKEIzHLMkQCcA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=tle.id.au; dkim=pass (2048-bit key; unprotected) header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=WNc1k/iw; dkim-atps=neutral; spf=none (client-ip=2607:f8b0:4864:20::1330; helo=mail-dy1-x1330.google.com; envelope-from=8@tle.id.au; receiver=lists.ozlabs.org) smtp.mailfrom=tle.id.au
Authentication-Results: lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=tle.id.au
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=WNc1k/iw;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=none (no SPF record) smtp.mailfrom=tle.id.au (client-ip=2607:f8b0:4864:20::1330; helo=mail-dy1-x1330.google.com; envelope-from=8@tle.id.au; receiver=lists.ozlabs.org)
Received: from mail-dy1-x1330.google.com (mail-dy1-x1330.google.com [IPv6:2607:f8b0:4864:20::1330])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jq7nx00bHz3cN4
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 16 Dec 2026 20:26:12 +1100 (AEDT)
Received: by mail-dy1-x1330.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso4118295eec.0
        for <linuxppc-dev@lists.ozlabs.org>; Wed, 16 Dec 2026 01:26:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tle.id.au; s=google; t=1797413170; x=1798017970; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/Hcy8oZRTgPiRKI3UXSCJmLYQdIjpYYzp8byuJRR8Kw=;
        b=WNc1k/iwmheIuUWvOcIf8Xy8/0/5FJf4hSYjqkapHLnwpAXDcw6S62TiOI+T8vt1bv
         D/o+41ABweOafHvogsfDn4EiasNVRRDWA5Ma0lkCNNu5hm4NaqAWWDi2r1v/KvCoqZRj
         sdxUj+BPkx/3pI0r63lUyBpm56rlFwI0vdVLpaAMXxzPn1B9AZPR3EFl6cmM9Wpz9JI7
         YnksXskMtx1h5O0iNK34zR1yT6r0GVZjyFuRC2QSthsV/mEaZFuPttkfttsbD3+JlcpB
         PlfS1Zsx4Yhvsj5KuFpTsjLjyLOusrEZ0wlj6QihdTsb8TjNtPpLaIuxuIC2eQrwNfGx
         WzXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797413170; x=1798017970;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/Hcy8oZRTgPiRKI3UXSCJmLYQdIjpYYzp8byuJRR8Kw=;
        b=I+jlZC6CFji7RPiK1lN6gZCpvFgdoJsWLWqTmSuVtNc6Rhctkrb/7DAPb7Gmn+KxJv
         IcM4fsqnmX3k2U3aVNDIk8UuwdRcBTwaTzLyxSg4rMiuYi6p8aohnnkEhFUSdcUZG31J
         kfxkFeA2gntwG4+dmZODKfbp4rQJnGB0PqaAZGltShRl9qx5wc7KccBqs0pDTH5LFlvu
         8aoMp6MqZdrAmkxgzwCwlsJj55vMqexovTyV7QLg4KM4kEXD/X/C/beTWdQ9MpeTv+uf
         e9QbP6KFK8gKuytnLIBEthkTb+HtPN3SsloFvNY+TsL05tuXuT34TvIjpQWoJ+0DtgBZ
         FZeA==
X-Forwarded-Encrypted: i=1; AL+hErE04enMCF61gioFeVktEhk0aTMCOg1qDZcLX+LpMJ7NZ4i4PZ3TJzR192lA+Fd3zdkfWfEyzCOIBSL72Fw=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uEsve01wirPskUW3gG4ahZ8ZPopq7AmZq0XeyM1CvRjDJO/rtEH
	hvwLxfZ1LeiDsTc+tzEMeQIxu6jOWCoHEQxJ8RC9gCAGdXGYS7WP/z167oUNYjtfSE4=
X-Gm-Gg: AZFdTZdam7pIznRlYTHWtLZaLPpkPrBilpk8DiQHLuDygrazjCzIDswXOe0v4mGhAXP
	nxz3UmQc0vBS8sFtvbJiH2x4OnZ1dvfOiVVlsq1fCWTVOjXzm0c1qwDka38yxpo49o10AEVTm7N
	SUrPmSzlD/vkRTkHob3+nlIQivGyhsruw8BzvJYUUG2P2fCraLRWaTju+EosbdHhiiKy0t1jiiM
	3dpei6neat/Ze+BoXqV1MxEpqshru17OAm3GW99RRnkbNjcJ/vy0+gOuq9KugeyMOm29j8QdQur
	NvlXWZ+Ut9xQfH+lp7jp+ei89uc1Z+WH8bNmw8N1iewGwrbeARUK89+NrXWURKB6CPCgLhPiJJt
	2vpqiOFMllZPnt1pDU59jlIlb2vRqyS0tsKcj00gK2iEsAOsz69r1J/G/PaGL3IsChf6wlBQzQn
	nalLjaOL8vohhfzdRp9umFlcUQDLJXXkb/fABuMSax1wqzNnTopPtTQVEt65MEuR9/g7oFSccNP
	uU1JPvpqp+QGeiAPc7q4EdD0MM0hgJnTBny3Bxu9EtATuQ3bLjY4g0eVOG289sUrhCgWpq/C1AK
	XVLeoYvvB/rdnPe7U1jU0rINFCtA4bbjkCQvPWdeyiLqqjIA5cVZJf4YkTVk+F8ODqkbyXaqRBi
	TLOzfJs7wMnR15U8UMtgUgMyNJo/fRlkG0IZLhCTRFfih6T6vs656fTLeM9Jc4jriZV4LluCbJX
	+8x/76A3sbc49mBEo=
X-Received: by 2002:a05:693c:2d8a:b0:387:4cfc:7ea0 with SMTP id 5a478bee46e88-38a57464adbmr2049285eec.2.1797413169764;
        Wed, 16 Dec 2026 01:26:09 -0800 (PST)
Received: from MacBookPro.lan (2403-4800-34cf-9200-90fa-ce94-a96a-7eec.sta.dodo.net.au. [2403:4800:34cf:9200:90fa:ce94:a96a:7eec])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a9308esm10497759eec.28.2026.12.16.01.26.06
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 16 Dec 2026 01:26:09 -0800 (PST)
From: =?UTF-8?q?Trung=20L=C3=AA?= <8@tle.id.au>
To: amd-gfx@lists.freedesktop.org
Cc: =?UTF-8?q?Trung=20L=C3=AA?= <8@tle.id.au>,
	Alex Deucher <alexander.deucher@amd.com>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	dri-devel@lists.freedesktop.org,
	linuxppc-dev@lists.ozlabs.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] drm/amdgpu: don't unload MP1 at shutdown on PowerNV before SMU 13
Date: Wed, 16 Dec 2026 20:26:00 +1100
Message-ID: <20261216092600.76067-1-8@tle.id.au>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261215233933.51378-1-8@tle.id.au>
References: <20261215233933.51378-1-8@tle.id.au>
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

A new data point, which qualifies one statement in the commit message:

> Resetting the slot afterwards is not an alternative. With the GPU in the
> failed state, an EEH recovery of its slot completes, but the reset on
> init then fails with the SMU not responding at all.

That holds for a reset done after the failed probe. A reset done before
the next kernel's driver touches the GPU does recover it.

Tested on the same machine and card, stock 7.3.8, bare metal:

 - Normal reboot with amdgpu bound, so PrepareMp1ForUnload is sent.
 - Next boot with rd.driver.blacklist=amdgpu modprobe.blacklist=amdgpu.
   The GPU still has the previous kernel's state (command register 0544,
   BAR 0 at 8GB), so nothing has reset it.
 - Reset the bus below the card's downstream port:
     echo 1 > /sys/bus/pci/devices/0000:02:00.0/reset_subordinate
 - modprobe amdgpu:

  amdgpu 0000:03:00.0: enabling device (0544 -> 0546)
  amdgpu 0000:03:00.0: GPU posting now...
  amdgpu 0000:03:00.0: SMU is initialized successfully!
  [drm] Initialized amdgpu 3.64.0 for 0000:03:00.0 on minor 1

(0544 here is only the PCI core restoring the saved config space after
the reset.) The driver posts the card and does not attempt a MODE1
reset. The same sequence without the bus reset gives the failure in the
commit message: I reproduced that again earlier the same evening.

So the difference from my earlier EEH test is the order: there the driver
had already tried MODE1 and PSP resets on the unloaded SMU before the
slot was reset.

I first noticed this with the card passed through to a KVM guest with
vfio-pci, where a guest reboot works because VFIO resets the bus between
the two kernels.

This suggests a second way to fix it: have the platform reset the GPU
before the next kernel probes it, at shutdown or early in boot on
PowerNV, and leave amdgpu_pci_shutdown() alone. I have only done the
reset by hand, as above.

I can pursue either. Skipping the unload is small and contained in the
driver. A platform reset would not depend on the SMU version, and would
cover kexec too. I would be grateful for a steer on which you prefer
before I send a v3. If it is this patch, v3 will leave the unload in
place for only MP1 13.0.0, 13.0.7, 13.0.10, 14.0.2 and 14.0.3, as the
Sashiko review of v2 asked.

