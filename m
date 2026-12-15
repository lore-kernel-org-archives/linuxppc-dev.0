Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBEBB606A31D
	for <linuxppc-dev@archiver.kernel.org>; Tue, 15 Dec 2026 21:55:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JM9UbsO8
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jprRk3d4bz3dCH;
	Wed, 16 Dec 2026 08:54:26 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=209.85.161.71
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797371666;
	cv=none; b=MA1KpttO0mmpEKL6H5isz+jq4EKJ1GnNpl2fs1vCMZ6jmDDQt+GYJ5Xts7DN10nizpSofQVkAj96N+P9OkrO+jHE8vJqJY3wG/vVpmj93LsVjsihLcYKD+EsRrRbRNZ51iNSWacOQ7mmxIhdTF6sE6SIqDMkqutpgeQyPGWZbEUMHsEctmtFauZnyjWbA2q/4XIMz7CoQlIx9hn2Th1mgtOeQHzDgM2Ds+8UfcgmjWyASgSlwv59+vFbSlymI87pFEkv+jjiQmAdxXfykibLsTYEjIUxv5VBmnHSxByDQoVsUK5NbIN0AQyFrR9G+eRMspK98fVgAqBGvYYaRF3kMA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797371666; c=relaxed/relaxed;
	bh=oaJkEXB8Iuwc9RJF1X5HoLegsuqLA/Aq+MrYUmgZ0VQ=;
	h=Date:In-Reply-To:Mime-Version:References:Message-ID:Subject:From:
	 To:Cc:Content-Type; b=N8JvWRnquhoxxXwtHklIBjoEnG7gqHB1iLFMLcoLOTeLXht4PxJjEJtBzdu4MN/eI+xuh1AzmaEz2jDWARLGgzvBT+MfGxSgA1qjHjEJjCn8h0nUEx+NaTv6sqBlkIv+jy9da4EvbDvSHi/K313rWMRBpk+WnJztAJDG+mG+4iXx/ZpKpeQL/hjjGJtGokkKgGSblAhBd6PxSaWQluyYnaRhLSAB5O6/LTho6TR0p8R4GnvWXNS4dyO4BybFKUsLZyyH5Yu1RueL12dLj6KHo78y+sH550tmx1+RS8SW648CXVssibaAF0xszMZBYjU7rXjIWYcFIkSKJrFuuwF2Cg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=google.com; dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JM9UbsO8; dkim-atps=neutral; spf=pass (client-ip=209.85.161.71; helo=mail-oo1-f71.google.com; envelope-from=3drchawgkdgmenbumbdlhpphmf.dpnmjovyqqd-efwmjtut.pambct.psh@flex--dmatlack.bounces.google.com; receiver=lists.ozlabs.org) smtp.mailfrom=flex--dmatlack.bounces.google.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JM9UbsO8;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=flex--dmatlack.bounces.google.com (client-ip=209.85.161.71; helo=mail-oo1-f71.google.com; envelope-from=3drchawgkdgmenbumbdlhpphmf.dpnmjovyqqd-efwmjtut.pambct.psh@flex--dmatlack.bounces.google.com; receiver=lists.ozlabs.org)
Received: from mail-oo1-f71.google.com (mail-oo1-f71.google.com [209.85.161.71])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jprRj4Hz7z3d95
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 16 Dec 2026 08:54:25 +1100 (AEDT)
Received: by mail-oo1-f71.google.com with SMTP id 006d021491bc7-71f0c240aeeso249348eaf.2
        for <linuxppc-dev@lists.ozlabs.org>; Tue, 15 Dec 2026 13:54:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797371663; x=1797976463; darn=lists.ozlabs.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oaJkEXB8Iuwc9RJF1X5HoLegsuqLA/Aq+MrYUmgZ0VQ=;
        b=JM9UbsO8yDvs6/7jr/BRbeiqUIgEQ1WNQTRkyeKK/wzM35CMnAoX8wYode/0jvpLeI
         4Q5lvnuvAfCUmfaKECBbgzfou8CCgoFUpSb6hKBXFeqjOHD9VYOcyGzQC1IWxhEamTl6
         nzea7ancNrOBcSnMuB2cWiaWJz7kYEEUoCQl2hFTv9RzdOjKAYd2mqA/qcggcLY3IVII
         D65uJyHG3WXr0mR8sKrO9v1Go1+3MGb3MM5D8gcF9HbDQsU6OYxkmgXfxyOzNrnp5O05
         JSnyGbr4fGA3cogD0ueT8v0U0K/juseiK3vyDlbl02EWLab5ylKWNJ4OGVqhTxkCsWU0
         DNyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797371663; x=1797976463;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oaJkEXB8Iuwc9RJF1X5HoLegsuqLA/Aq+MrYUmgZ0VQ=;
        b=Q3+J7XlVtWcvvJg7nMpKgud+bO4YZu62k8GH8Ao0byxUR8xgHFFK0Alls5ioa6ppnH
         dzaAbsZF1aGLGE4Hte3KEXSnOEy/R1QM4n87T+SPgbIzMUw70WhSfcl66QkW2Rckiu7r
         cdIWSV63lMHFWzigvQ5LIONl/YJIkIGL/aLvznRSf/Cjh5KZ+BilVyU9rmTWsqJdB/+b
         CI+FSNUK4qMbWwZM7G8eMWtq0D9P9QT6trg+oz6T71E5JB8DYaGHK4vUMFLmP0Ftri7L
         R0Ro0e91dkEBc97xuMEvIMEyqNqQphVQm93AE34gCi/ZEabvsDUSE1cfTJxkqULKLwuU
         kq/A==
X-Forwarded-Encrypted: i=1; AL+hErFzZRDqYV5qZUi7PvJKlaFoy93nYr+kIAYL5C19XzAYy22FMSUolHDPPVRTvNjn28lB6DXRkyKTexgkHp0=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uFpcn0sCp5DmdcVBNgXyqvns3cZBB8q0yx/qtvs8Ky3avBoi89Q
	uYR/Ulbx9hHERkX75ieS2IgU+iljh7Zk72fT8jAlZGzpIliswd1ADI/gUIm9u84slb4t+BKEmik
	vz8ZPGUTtu30H1g==
X-Received: from iovs22.prod.google.com ([2002:a05:6602:2bd6:b0:9e9:e318:2af9])
 (user=dmatlack job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:e18:b0:71a:fb85:d073 with SMTP id 006d021491bc7-71ff902cf91mr46795eaf.85.1797371662743;
 Tue, 15 Dec 2026 13:54:22 -0800 (PST)
Date: Tue, 15 Dec 2026 21:53:58 +0000
In-Reply-To: <20261215215406.985352-1-dmatlack@google.com>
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
Mime-Version: 1.0
References: <20261215215406.985352-1-dmatlack@google.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261215215406.985352-13-dmatlack@google.com>
Subject: [PATCH v3 12/20] PCI/PTM: Save PTM state in the saved config store
From: David Matlack <dmatlack@google.com>
To: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
	linux-pci@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
	linux-scsi@vger.kernel.org, liveupdate@lists.linux.dev
Cc: Alexander Graf <graf@amazon.com>, Alex Deucher <alexander.deucher@amd.com>, 
	Alex Williamson <alex@shazbot.org>, Bjorn Helgaas <bhelgaas@google.com>, 
	"=?UTF-8?q?Christian=20K=C3=B6nig?=" <christian.koenig@amd.com>, David Airlie <airlied@gmail.com>, 
	David Matlack <dmatlack@google.com>, 
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, Jason Gunthorpe <jgg@nvidia.com>, 
	Jonathan Corbet <corbet@lwn.net>, Josh Hilke <jrhilke@google.com>, Kenneth Feng <kenneth.feng@amd.com>, 
	Lukas Wunner <lukas@wunner.de>, "Martin K. Petersen" <mkp@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
	"Oliver O'Halloran" <oohall@gmail.com>, Pasha Tatashin <pasha.tatashin@soleen.com>, 
	Pasha Tatashin <tatashin@kernel.org>, Pratyush Yadav <pratyush@kernel.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Samiullah Khawaja <skhawaja@google.com>, 
	Shuah Khan <skhan@linuxfoundation.org>, Simona Vetter <simona@ffwll.ch>, 
	Sourabh Jain <sourabhjain@linux.ibm.com>, Vipin Sharma <vipinsh@google.com>
Content-Type: text/plain; charset="UTF-8"
X-Spam-Status: No, score=-26.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Save and restore the PTM Control register through the per-device saved
config store instead of a private pci_cap_saved_state buffer.

Reserve the register in pci_reserve_ptm_state(), called from
pci_ptm_init(). pci_ptm_init() ignored allocation failure of the old
buffer; a failure to allocate the store is now reported once during
device setup.

No other functional change intended.

Signed-off-by: David Matlack <dmatlack@google.com>
---
 drivers/pci/pcie/ptm.c | 33 ++++++++++-----------------------
 1 file changed, 10 insertions(+), 23 deletions(-)

diff --git a/drivers/pci/pcie/ptm.c b/drivers/pci/pcie/ptm.c
index bd3bd39f6372..b932d0b40b04 100644
--- a/drivers/pci/pcie/ptm.c
+++ b/drivers/pci/pcie/ptm.c
@@ -34,6 +34,11 @@ static struct pci_dev *pci_upstream_ptm(struct pci_dev *dev)
 	return NULL;
 }
 
+static void pci_reserve_ptm_state(struct pci_dev *dev)
+{
+	pci_saved_config_reserve(dev, dev->ptm_cap + PCI_PTM_CTRL, sizeof(u32));
+}
+
 /*
  * Find the PTM Capability (if present) and extract the information we need
  * to use it.
@@ -53,7 +58,7 @@ void pci_ptm_init(struct pci_dev *dev)
 
 	dev->ptm_cap = ptm;
 	atomic_set(&dev->ptm_enable_cnt, 0);
-	pci_add_ext_cap_save_buffer(dev, PCI_EXT_CAP_ID_PTM, sizeof(u32));
+	pci_reserve_ptm_state(dev);
 
 	pci_read_config_dword(dev, ptm + PCI_PTM_CAP, &cap);
 	dev->ptm_granularity = FIELD_GET(PCI_PTM_GRANULARITY_MASK, cap);
@@ -90,36 +95,18 @@ void pci_ptm_init(struct pci_dev *dev)
 
 void pci_save_ptm_state(struct pci_dev *dev)
 {
-	u16 ptm = dev->ptm_cap;
-	struct pci_cap_saved_state *save_state;
-	u32 *cap;
-
-	if (!ptm)
+	if (!dev->ptm_cap)
 		return;
 
-	save_state = pci_find_saved_ext_cap(dev, PCI_EXT_CAP_ID_PTM);
-	if (!save_state)
-		return;
-
-	cap = (u32 *)&save_state->cap.data[0];
-	pci_read_config_dword(dev, ptm + PCI_PTM_CTRL, cap);
+	pci_saved_config_save_dword(dev, dev->ptm_cap + PCI_PTM_CTRL);
 }
 
 void pci_restore_ptm_state(struct pci_dev *dev)
 {
-	u16 ptm = dev->ptm_cap;
-	struct pci_cap_saved_state *save_state;
-	u32 *cap;
-
-	if (!ptm)
-		return;
-
-	save_state = pci_find_saved_ext_cap(dev, PCI_EXT_CAP_ID_PTM);
-	if (!save_state)
+	if (!dev->ptm_cap)
 		return;
 
-	cap = (u32 *)&save_state->cap.data[0];
-	pci_write_config_dword(dev, ptm + PCI_PTM_CTRL, *cap);
+	pci_saved_config_restore_dword(dev, dev->ptm_cap + PCI_PTM_CTRL);
 }
 
 /* Enable PTM in the Control register if possible */
-- 
2.98.0.rc1.299.g237ac43ce3-goog


