Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFD6A606A31D
	for <linuxppc-dev@archiver.kernel.org>; Tue, 15 Dec 2026 21:56:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GShIaV+N
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jprRp55sYz3dRZ;
	Wed, 16 Dec 2026 08:54:30 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=209.85.161.69
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797371670;
	cv=none; b=OxefPMprbqyvUwuRtR/g4LsoV15gMY5w9dFK4KR0D01D0WrTJ2I0V+CbpXtVuTc67WFohWa7kAVnUD4nVerz5q5DHMbPexn+PEUrvAUXerg3qTHwFRerpfNPOecxGADFVTe7m2bkL8IYGg+EQIRGvGG1l3v5Tw/77+zFffkuSxxovI/wH6eXhL7EvvgWT/J2DNV8xWOH+7HsxsTgMl/eF1yqAiwPEGMAf/JYeyJHQhSaYY7OnDGs4lkdBWLo1RbPUFosYE3sZYAyFs0ZBHKXM+DJ0kHsl9gZWP7rk826uyviTiXByP0r/bDrnOFG5mL0TLRCkaOtw1VYGApr1EWxXQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797371670; c=relaxed/relaxed;
	bh=KFnduYhjFK72EHmWwde6SEkmbepZqd9D+wBHrbBaKHE=;
	h=Date:In-Reply-To:Mime-Version:References:Message-ID:Subject:From:
	 To:Cc:Content-Type; b=HNnFMQHYQDYhoAXoacIVmIVsmrIPIZdKynf1TFfudEvoT5L1SeZipgC6O29cPFV/pjt3/6shChAMoGU8ta2F5gTPeZWCbzbJMmrYkldSCTekp2dkOCmJ7S0oOVFLGFyAijT8fgKaVmNn9DwmW6mKS8ZqusIgd5yd3ptNYMdVUWsyhPbBXsOI+kVU55YxyL3soCeGz5Ifs5JE4mt1s8zNPDxeMsaXkfIVik1lNQ738Nq5YV1E5OZFxafAESK/Vfo1eRIY3RMjosLsQcV1anYTb3153a29Pgp47amsXL+TwO5WIVbtt4GDrhmE5RGa/vngkh0gb2iYE8d+vgyYHI/t+g==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=google.com; dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GShIaV+N; dkim-atps=neutral; spf=pass (client-ip=209.85.161.69; helo=mail-oo1-f69.google.com; envelope-from=3e7chawgkdggjsgzrgiqmuumrk.iusrotadvvi-jkbroyzy.ufrghy.uxm@flex--dmatlack.bounces.google.com; receiver=lists.ozlabs.org) smtp.mailfrom=flex--dmatlack.bounces.google.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GShIaV+N;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=flex--dmatlack.bounces.google.com (client-ip=209.85.161.69; helo=mail-oo1-f69.google.com; envelope-from=3e7chawgkdggjsgzrgiqmuumrk.iusrotadvvi-jkbroyzy.ufrghy.uxm@flex--dmatlack.bounces.google.com; receiver=lists.ozlabs.org)
Received: from mail-oo1-f69.google.com (mail-oo1-f69.google.com [209.85.161.69])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jprRn6wtRz3dKm
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 16 Dec 2026 08:54:29 +1100 (AEDT)
Received: by mail-oo1-f69.google.com with SMTP id 006d021491bc7-702a9029845so1245606eaf.2
        for <linuxppc-dev@lists.ozlabs.org>; Tue, 15 Dec 2026 13:54:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797371667; x=1797976467; darn=lists.ozlabs.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KFnduYhjFK72EHmWwde6SEkmbepZqd9D+wBHrbBaKHE=;
        b=GShIaV+NKOKfBS1QwyX+z8iv7qJilfHeGw7S5107CTu32E+vrpfJy0X6vDCsDWyyL1
         8rzNFjQfRANj0dIUq+SUGAga9GDa/zJ8bjJXZDA514px5VNK2rZGGq4OKSbDBwGA5Q5+
         UFZz2OvjHkYae8xL1vaeMS6Qzp8VMMgGsWRg9g80JYSNt3V83dF06Bd6ZN+BYNmCrngh
         MKXnyLPNAIYlAyvkkPNnQ7Lcr+k2hpfzFEk8UX3Ik6lLIYpqyTTzzniSvYB2G7QeYxEt
         zpNTChPOYPS/vO6Sr/v0TNZYdNXcke5m26UMknGxrrXL6CaQrBhyftVPH3pzexV0NFeZ
         ftOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797371667; x=1797976467;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KFnduYhjFK72EHmWwde6SEkmbepZqd9D+wBHrbBaKHE=;
        b=u0mqbB03ZrwsQXbBdGazii8eM3jYoonx1rSjXfElCvplMfv2YjK0BkEUDGIcnOk6Mz
         bqoOyQFnDBE/lKszbTeZGCptwBtN/X79e32CZKIHOVjqTGx/AkgfNrs/nT21z3trDQGr
         L5ZKSySD0l3jthpAxDXlCuNgrU3+2FFrKhKD/pCnM4OhfqYBZewgFzwh/cwxZWU+SU7C
         g4xfpAsSK+OtYfw4NSS11icFzkwlhG1GmTr1DQENJM+us0pMkshoUamIA6ymtMe7MANs
         mr3QwrYbmgbcuTuMG5iFeBTEtoWK7WxR+DhBLV7yjBGQdGUI7qY+RMKai+S9Ehrh6/gC
         Sn/g==
X-Forwarded-Encrypted: i=1; AL+hErFohK1EfWYYgAYa2BrruJOMTLRP1vdTgmrG51ra2rm6HQB/q7+6Xhz7m1iO3IlVMpDwB5oOLB7pYLwsZCQ=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uHaDGT8+2ZnewEIsbnDa75BJtw7uCIqzZU9sRAAKPpHCqeISBX2
	MlE2AC8zSLvvu1GNli85v3CJbPzwymy4dXDdSQskvFM1ymf8pdPoRov1G4U2ioLCMLlZvU18n7R
	5+Tz+rjJ3rJKnvA==
X-Received: from iobgr5.prod.google.com ([2002:a05:6602:4f85:b0:9c7:85f4:7637])
 (user=dmatlack job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:83d4:20b0:71a:e0e8:bbeb with SMTP id 006d021491bc7-71ff7ec53d8mr47730eaf.88.1797371667171;
 Tue, 15 Dec 2026 13:54:27 -0800 (PST)
Date: Tue, 15 Dec 2026 21:54:02 +0000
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
Message-ID: <20261215215406.985352-17-dmatlack@google.com>
Subject: [PATCH v3 16/20] PCI/VC: Split the VC Resource Control restore into a helper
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

Move the restore of the VC Resource Control register out of
pci_vc_do_save_buffer() and into pci_vc_restore_res_ctrl().

Restoring this register is more involved than the rest of the walk: the
enable bit has to be preserved across the write, the port arbitration
table may have to be reloaded, and the VC may have to be re-enabled
afterwards. Inlined in the middle of a loop that is already sizing,
saving and restoring three kinds of register, it is hard to see where
that sequence begins and ends.

No functional change intended.

Signed-off-by: David Matlack <dmatlack@google.com>
---
 drivers/pci/vc.c | 51 ++++++++++++++++++++++++++++++++----------------
 1 file changed, 34 insertions(+), 17 deletions(-)

diff --git a/drivers/pci/vc.c b/drivers/pci/vc.c
index a4ff7f5f66dd..5b507207d56d 100644
--- a/drivers/pci/vc.c
+++ b/drivers/pci/vc.c
@@ -168,6 +168,37 @@ static void pci_vc_enable(struct pci_dev *dev, int pos, int res)
 		pci_err(link, "VC%d negotiation stuck pending\n", id);
 }
 
+/**
+ * pci_vc_restore_res_ctrl - Restore a VC Resource Control Register
+ * @dev: device
+ * @pos: starting position of VC capability (VC/VC9/MFVC)
+ * @res: VC resource number, ie. VCn (0-7)
+ * @ctrl: saved VC Resource Control Register
+ */
+static void pci_vc_restore_res_ctrl(struct pci_dev *dev, int pos, int res,
+				    u32 ctrl)
+{
+	int ctrl_pos = pos + PCI_VC_RES_CTRL + (res * PCI_CAP_VC_PER_VC_SIZEOF);
+	u32 tmp;
+
+	/*
+	 * For an FLR case, the VC config may remain.  Preserve enable bit,
+	 * restore the rest.
+	 */
+	pci_read_config_dword(dev, ctrl_pos, &tmp);
+	tmp &= PCI_VC_RES_CTRL_ENABLE;
+	tmp |= ctrl & ~PCI_VC_RES_CTRL_ENABLE;
+	pci_write_config_dword(dev, ctrl_pos, tmp);
+
+	/* Load port arbitration table if used */
+	if (ctrl & PCI_VC_RES_CTRL_ARB_SELECT)
+		pci_vc_load_port_arb_table(dev, pos, res);
+
+	/* Re-enable if needed */
+	if ((ctrl ^ tmp) & PCI_VC_RES_CTRL_ENABLE)
+		pci_vc_enable(dev, pos, res);
+}
+
 /**
  * pci_vc_do_save_buffer - Size, save, or restore VC state
  * @dev: device
@@ -311,23 +342,9 @@ static int pci_vc_do_save_buffer(struct pci_dev *dev, int pos,
 			if (save)
 				pci_read_config_dword(dev, ctrl_pos,
 						      (u32 *)buf);
-			else {
-				u32 tmp, ctrl = *(u32 *)buf;
-				/*
-				 * For an FLR case, the VC config may remain.
-				 * Preserve enable bit, restore the rest.
-				 */
-				pci_read_config_dword(dev, ctrl_pos, &tmp);
-				tmp &= PCI_VC_RES_CTRL_ENABLE;
-				tmp |= ctrl & ~PCI_VC_RES_CTRL_ENABLE;
-				pci_write_config_dword(dev, ctrl_pos, tmp);
-				/* Load port arbitration table if used */
-				if (ctrl & PCI_VC_RES_CTRL_ARB_SELECT)
-					pci_vc_load_port_arb_table(dev, pos, i);
-				/* Re-enable if needed */
-				if ((ctrl ^ tmp) & PCI_VC_RES_CTRL_ENABLE)
-					pci_vc_enable(dev, pos, i);
-			}
+			else
+				pci_vc_restore_res_ctrl(dev, pos, i,
+							*(u32 *)buf);
 			buf += 4;
 		}
 		len += 4;
-- 
2.98.0.rc1.299.g237ac43ce3-goog


