Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE43E606A68E
	for <linuxppc-dev@archiver.kernel.org>; Tue, 15 Dec 2026 04:14:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ata+2UPP
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jpNwP0CWgz30NF;
	Tue, 15 Dec 2026 15:14:13 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797308052;
	cv=none; b=C0dhYmjjfj+QxQfHwDBoUWmD8/YtXujfX8gkQlLtQA230XpdH9tf4BWe1ZJbMD29F7x5oS522LUlkF3WeymR1xnnYFkWgbPSRGkfXtAay6/C5qqFs9MysXUSgiiaVebjsPndDfzABoqBMG9c55GItApCzZ0jczQzayBHqv7PLZTTZgVHaB2BlcpNS+ciEDDlxprQZIwBlmTuieXMhMBX2lQ3C4Q2/Dtms/F/atzyUY2M02KEwqmfIh1B+ssFvIeobCmL7EjwFPH8tkyswZiAK6BPV4DMm56pzENf0BXN2HSgwKHgA+7iGfbxPfEWeOV/OHjudghzXUga2wQPe7i84g==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797308052; c=relaxed/relaxed;
	bh=erH7IIloAb8befQWNNT71alyfsRoFN3aGbgNTy8FIAM=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type; b=E6V1J+rW5l9f+ad8PpZT/AMIYjzjNUGB9BLqHFNRzqmNLMVMvM68/OS7z6cM8y9EvKNVpm+bceRbuElAN5AMoPGpxJMx341Uh1Ws2We/oykuWOf13tL5UP9aIAvggAMHLM4ooaPVsf+FHrktfxw2nof4szybIGyy7yu1CYQTsq+oQo+ZTB8AvsmrvVbb2aUm9fO2Ofk+DPbXKxTy82jfTcpeyBIgJpAb7kBvC9Ma4HW/0XXeEuvqXSr0UF2MFA29Mgk5Obk6p7Qyh4ErqYFhA3Du+mRqb0fl+UvjMLdSamrOEpm7n3+JUg1dm2oBIXRbwyrrToRhRoTRBHtV1uX2/w==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ata+2UPP; dkim-atps=neutral; spf=pass (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=mkp@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ata+2UPP;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=mkp@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jpNwN0mdkz30DY
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 15 Dec 2026 15:14:12 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 5F4D840B34;
	Tue, 15 Dec 2026 04:14:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E22831F01565;
	Tue, 15 Dec 2026 04:14:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797308049;
	bh=erH7IIloAb8befQWNNT71alyfsRoFN3aGbgNTy8FIAM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Ata+2UPPWNrB6SdjpthP5kjV2f16fUpQEowZKtsRnQdyP6jlkwPoQC8EEaXQYytKW
	 iQQzzKRyFjYfqsJJC3yo5UWGd9BZiVZVB5lDBPQHlARQwi6k3rj+CkVddAv2yGByAU
	 9Uc5IHSM5f9TKrYGRRqmBW3DPI2178hHpYCzo/zt/vZzdpefdQR6+Kj9MTZVjLONhG
	 cqBh6Jh7pIdpaC5feaRhq/GIxI4vECiMfpVPGWjc7GgqpB+Vi3lShwxIOA9AFnzE2w
	 vyqOq/SF2uLurBKzPQkrW/ODXoNjnoMHng3626XkN6JlfoTseaPKCFkMLBiGjVErqL
	 GGQjWNbL+WXQw==
From: "Martin K. Petersen (Oracle)" <mkp@kernel.org>
To: Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
	Tyrel Datwyler <tyreld@linux.ibm.com>,
	Brian King <brking@linux.vnet.ibm.com>,
	Brian King <brking@linux.ibm.com>,
	Dave Marquardt <davemarq@linux.ibm.com>
Cc: "Martin K . Petersen" <mkp@kernel.org>,
	linux-scsi@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v21 00/13] scsi: ibmvfc: make ibmvfc support FPIN messages
Date: Mon, 14 Dec 2026 23:13:49 -0500
Message-ID: <179730176518.1442515.1777196518807820075.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202-ibmvfc-fpin-support-v21-0-f678de2c7bb4@linux.ibm.com>
References: <20261202-ibmvfc-fpin-support-v21-0-f678de2c7bb4@linux.ibm.com>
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-15.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 02 Dec 2026 11:28:54 -0600, Dave Marquardt wrote:

> This patch series adds FPIN (fabric performance impact notification)
> support to the ibmvfc (IBM Virtual Fibre Channel) driver. This comes
> in three flavors:
> 
> - basic, to recognize existing FPIN messages from the virtual I/O
>   server (VIOS) (patch 6)
> - full, supporting additional FPIN information and using its own
>   asynchronous sub-queue and interrupt (patches 8-12)
> - extended, supporting FC-LS-5 (patch 13)
> 
> [...]

Applied to 7.5/scsi-queue, thanks!

[01/13] scsi: ibmvfc: fix IRQ leak and guard deregister on channel reg failure
        https://git.kernel.org/mkp/scsi/c/2144ffd13822
[02/13] scsi: ibmvfc: fix potential clobbering of rc after failed irq setup
        https://git.kernel.org/mkp/scsi/c/782e07579d78
[03/13] scsi: ibmvfc: fix potential NULL pointer dereference on failed queue allocation
        https://git.kernel.org/mkp/scsi/c/c762968fbba6
[04/13] scsi: ibmvfc: fix stale rc and IRQ mapping leak in ibmvfc_register_channel()
        https://git.kernel.org/mkp/scsi/c/1962e80246ad
[05/13] scsi: ibmvfc: fix resource leaks on partial queue allocation failure
        https://git.kernel.org/mkp/scsi/c/19f958f5a2b5
[06/13] scsi: ibmvfc: add basic FPIN support
        https://git.kernel.org/mkp/scsi/c/00a5c93d9660
[07/13] scsi: ibmvfc: add NOOP command support
        https://git.kernel.org/mkp/scsi/c/2bf55056fe26
[08/13] scsi: ibmvfc: add FPIN extended flag and async sub-CRQ queue handle
        https://git.kernel.org/mkp/scsi/c/f65a480442c4
[09/13] scsi: ibmvfc: extend async event handlers for async sub-CRQ events
        https://git.kernel.org/mkp/scsi/c/247a0efc1cd9
[10/13] scsi: ibmvfc: add interrupt routine for asynchronous sub CRQ
        https://git.kernel.org/mkp/scsi/c/2d29dc2f37c9
[11/13] scsi: ibmvfc: extend channel registration for async sub-CRQ
        https://git.kernel.org/mkp/scsi/c/91c51cc60bd8
[12/13] scsi: ibmvfc: register and use asynchronous sub CRQ for events
        https://git.kernel.org/mkp/scsi/c/d0bc9a4bea0a
[13/13] scsi: ibmvfc: handle extended FPIN events
        https://git.kernel.org/mkp/scsi/c/e7ede6d693b3

-- 
Martin K. Petersen

