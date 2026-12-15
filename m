Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D27DE606A321
	for <linuxppc-dev@archiver.kernel.org>; Tue, 15 Dec 2026 21:55:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=aF7FkmtN
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jprRg0WWZz3cjN;
	Wed, 16 Dec 2026 08:54:23 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::346"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797371662;
	cv=none; b=VQkvJW9CRi5Ub89F9CeQiaM3bP8arXGRSL0612WrlFR0xX00Nu+KLJ+y0o1CXN51ytYhFICAv7d4aphbxUcm1NE7wscAoZ1a62UzRzWGpsOZLUDTGskeY7ZGAG3j1hwX/csRnXQwYwG4Xg55SfXVmhGboAfqecYjaNQMrORT/XyWyho5tgBgoUeWqr3ZJ4CWEWChJ5bYjt+Y8vTrkOO+TDYI/HEimHMl1jhRoeemXkAU5TmDrbLjumGxAai7Sr62B7vwnHNAI2kkEq4tfHSlSt9LIOFMMVregRpVOeZz/I/Q6IFNSALSxfQDyFkft3PYphtNUWzjpJOV6YfyfeEyqw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797371662; c=relaxed/relaxed;
	bh=k2SgRDAlEJngUqG5GO8lGZjXdvd0VgL/0PWiXW3PX8Q=;
	h=Date:In-Reply-To:Mime-Version:References:Message-ID:Subject:From:
	 To:Cc:Content-Type; b=S3mO/jISw9RVNAYaghr33OQqRKOvGly2A3GhqNsrIiTZbM5m7qEwGE06RvEECGjAr8wb/yFkUD/J/el9L3LUn2dMxKPKN5FLUs0EcxGEWr0TY9Q67ViwWZxCBv8SUFheIV9xTizW2PRFrbbquzmoJAiEqSXQGIN4EvEIU9asA80LPfwP8798qQzuzlN7XqVIomh46EVS/F91zPY5UwYDVoIzb06o2T9MwM6hjOoNA0ncCWd2ECTzTMC8IxWSjJ/fu+nq3FQFpHVEFaAtGqmTfg9XYBM54Gw4Bo3ERsprq/ETYb/P/i7U2f6lpVQU8u/C/74vDfOXY6baBcwUZNERqg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=google.com; dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=aF7FkmtN; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::346; helo=mail-ot1-x346.google.com; envelope-from=3c7chawgkdgabk8rj8aiemmejc.amkjglsvnna-bctjgqrq.mxj89q.mpe@flex--dmatlack.bounces.google.com; receiver=lists.ozlabs.org) smtp.mailfrom=flex--dmatlack.bounces.google.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=aF7FkmtN;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=flex--dmatlack.bounces.google.com (client-ip=2607:f8b0:4864:20::346; helo=mail-ot1-x346.google.com; envelope-from=3c7chawgkdgabk8rj8aiemmejc.amkjglsvnna-bctjgqrq.mxj89q.mpe@flex--dmatlack.bounces.google.com; receiver=lists.ozlabs.org)
Received: from mail-ot1-x346.google.com (mail-ot1-x346.google.com [IPv6:2607:f8b0:4864:20::346])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jprRf03VCz3cf8
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 16 Dec 2026 08:54:21 +1100 (AEDT)
Received: by mail-ot1-x346.google.com with SMTP id 46e09a7af769-847e2926d94so1395776a34.0
        for <linuxppc-dev@lists.ozlabs.org>; Tue, 15 Dec 2026 13:54:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797371659; x=1797976459; darn=lists.ozlabs.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=k2SgRDAlEJngUqG5GO8lGZjXdvd0VgL/0PWiXW3PX8Q=;
        b=aF7FkmtNY5bqfUSfWm74n/8n5b8enOun1B7nY1KGAmUjJYK1P+7B7TYNcQvk1pj9M6
         jsHUlSnp64jH8Pg03dNF9d4VC9XQN0SlcHKW/pJaMwiB8rSqqJjktnLmvHKseoAC7NU7
         Y5nYkaKX6IEpqO+IazuolDOytALgzsxV7quY5RwCKKmZTwcqBeSu89PQMDHMHwiI3Zhy
         x5NRlbLuBRG0W/A8cdigOlbaUkhoo78npIGWwfEQWPnSL4dTzQeIb9I4TahqtYsyZPVv
         Vj5ftazOKF+gGnpIOQYRehlH0r1cc8OUs/6m6ypICpTWZ25RM5pzaNUKOQZW4AoxDfkP
         ++Ng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797371659; x=1797976459;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k2SgRDAlEJngUqG5GO8lGZjXdvd0VgL/0PWiXW3PX8Q=;
        b=w10iLQgyhvu96YdA7jckAUtvUgTsXhWXA3LO86BtIIAkRDWaV7xm1s1sVeujYhkAXz
         D4GgvbQznXt8bW+CTbdAQ3+cWnRJnZ3yyweEZPL1QxbX3IwLNkTqbbhUyU6WuLYLSBZp
         ujW5ats6KvbowzU4+gC03Ne/liTFrLKN5Hn+4xtIFBAWMQZU//WCCLx75ELsIvz7NYDd
         zy2zOeUawqlmBtJxZNgBY/e5Q1AgRfHc0ohIJY9MAFbT1QnO9rnynKfpRRr+P80zJNS4
         Cmj4kARw2+cBMXL1VJHyIBixF4bvZYjw5rjdFMcv0PGjeQV7HaPu8Jf3KJjKLovhAyUV
         nIrA==
X-Forwarded-Encrypted: i=1; AL+hErHF7F+gNBl1rr2micqbDRPLiNmLgIEQe+Oz51MYTUxiYZqG97WLYTXU0UvdLGPQ7l2qr9FSc7U5/KlpKLE=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uF8xxU2n3J+ZhxbipiDe7fujgBGsRuuRWSkjTTkpvOAohnv1B7i
	TOLIJSC/iD67i99n/ccpc5aR9WVXFrROUF80tikQGSgmW/l2Te0nI0QpQDRN+3FWAPZpIBwJgBl
	iJbxFZeBaKpGXNg==
X-Received: from iocou32-n2.prod.google.com ([2002:a05:6602:c320:20b0:9e0:f302:3530])
 (user=dmatlack job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:4207:b0:71b:2e57:16ee with SMTP id 006d021491bc7-71f6d180e11mr404002eaf.64.1797371659346;
 Tue, 15 Dec 2026 13:54:19 -0800 (PST)
Date: Tue, 15 Dec 2026 21:53:55 +0000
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
Message-ID: <20261215215406.985352-10-dmatlack@google.com>
Subject: [PATCH v3 09/20] PCI/ASPM: Save LTR state in the saved config store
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

Save and restore the LTR maximum latency registers through the per-device
saved config store instead of a private pci_cap_saved_state buffer.

Reserve the DWORD by its configuration space offset during device setup,
in pci_reserve_ltr_state(), and keep accessing the registers a DWORD at
a time because some devices only support DWORD access to them.

No functional change intended, other than dropping the per-capability
error messages.

Signed-off-by: David Matlack <dmatlack@google.com>
---
 drivers/pci/pci.c       |  8 +-------
 drivers/pci/pci.h       |  1 +
 drivers/pci/pcie/aspm.c | 28 +++++++++++++---------------
 3 files changed, 15 insertions(+), 22 deletions(-)

diff --git a/drivers/pci/pci.c b/drivers/pci/pci.c
index c8884ce2d2f6..555f6fb9ffb2 100644
--- a/drivers/pci/pci.c
+++ b/drivers/pci/pci.c
@@ -3779,15 +3779,9 @@ int pci_add_ext_cap_save_buffer(struct pci_dev *dev, u16 cap, unsigned int size)
  */
 void pci_allocate_cap_save_buffers(struct pci_dev *dev)
 {
-	int error;
-
 	pci_reserve_pcie_state(dev);
 	pci_reserve_pcix_state(dev);
-
-	error = pci_add_ext_cap_save_buffer(dev, PCI_EXT_CAP_ID_LTR,
-					    2 * sizeof(u16));
-	if (error)
-		pci_err(dev, "unable to allocate suspend buffer for LTR\n");
+	pci_reserve_ltr_state(dev);
 
 	pci_allocate_acs_save_buffer(dev);
 	pci_allocate_vc_save_buffers(dev);
diff --git a/drivers/pci/pci.h b/drivers/pci/pci.h
index ad0ae5fd0f14..df3ff5ea6e7d 100644
--- a/drivers/pci/pci.h
+++ b/drivers/pci/pci.h
@@ -1163,6 +1163,7 @@ int pcie_retrain_link(struct pci_dev *pdev, bool use_lt);
 
 /* ASPM-related functionality we need even without CONFIG_PCIEASPM */
 void pci_save_ltr_state(struct pci_dev *dev);
+void pci_reserve_ltr_state(struct pci_dev *dev);
 void pci_restore_ltr_state(struct pci_dev *dev);
 void pci_configure_aspm_l1ss(struct pci_dev *dev);
 void pci_save_aspm_l1ss_state(struct pci_dev *dev);
diff --git a/drivers/pci/pcie/aspm.c b/drivers/pci/pcie/aspm.c
index ba096fb4d5a6..02185642b1fc 100644
--- a/drivers/pci/pcie/aspm.c
+++ b/drivers/pci/pcie/aspm.c
@@ -30,8 +30,6 @@
 void pci_save_ltr_state(struct pci_dev *dev)
 {
 	int ltr;
-	struct pci_cap_saved_state *save_state;
-	u32 *cap;
 
 	if (!pci_is_pcie(dev))
 		return;
@@ -40,31 +38,31 @@ void pci_save_ltr_state(struct pci_dev *dev)
 	if (!ltr)
 		return;
 
-	save_state = pci_find_saved_ext_cap(dev, PCI_EXT_CAP_ID_LTR);
-	if (!save_state) {
-		pci_err(dev, "no suspend buffer for LTR; ASPM issues possible after resume\n");
+	/* Some broken devices only support dword access to LTR */
+	pci_saved_config_save_dword(dev, ltr + PCI_LTR_MAX_SNOOP_LAT);
+}
+
+void pci_reserve_ltr_state(struct pci_dev *dev)
+{
+	int ltr;
+
+	ltr = pci_find_ext_capability(dev, PCI_EXT_CAP_ID_LTR);
+	if (!ltr)
 		return;
-	}
 
-	/* Some broken devices only support dword access to LTR */
-	cap = &save_state->cap.data[0];
-	pci_read_config_dword(dev, ltr + PCI_LTR_MAX_SNOOP_LAT, cap);
+	pci_saved_config_reserve(dev, ltr + PCI_LTR_MAX_SNOOP_LAT, sizeof(u32));
 }
 
 void pci_restore_ltr_state(struct pci_dev *dev)
 {
-	struct pci_cap_saved_state *save_state;
 	int ltr;
-	u32 *cap;
 
-	save_state = pci_find_saved_ext_cap(dev, PCI_EXT_CAP_ID_LTR);
 	ltr = pci_find_ext_capability(dev, PCI_EXT_CAP_ID_LTR);
-	if (!save_state || !ltr)
+	if (!ltr)
 		return;
 
 	/* Some broken devices only support dword access to LTR */
-	cap = &save_state->cap.data[0];
-	pci_write_config_dword(dev, ltr + PCI_LTR_MAX_SNOOP_LAT, *cap);
+	pci_saved_config_restore_dword(dev, ltr + PCI_LTR_MAX_SNOOP_LAT);
 }
 
 void pci_configure_aspm_l1ss(struct pci_dev *pdev)
-- 
2.98.0.rc1.299.g237ac43ce3-goog


