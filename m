Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59DDF606A322
	for <linuxppc-dev@archiver.kernel.org>; Tue, 15 Dec 2026 21:55:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=EZoBmu/R
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jprRd6kZNz3cds;
	Wed, 16 Dec 2026 08:54:21 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2001:4860:4864:20::48"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797371661;
	cv=none; b=oAcJSnq54RlfE/wpI+g2ZSTvsDBFXaD82qE331Qy8Qp8k6gs8sCBlCrbuCk0uugKphCc0VAaksSSOSI5s9+CxrW3A9x4u/AcyT06UwbQQNZL2XzsNbLLHtF5Bu3ZPBQ7ioDWILk3nbWWsd7j54xWdQYZPG2SVEnVcW9ex1kxtzABMkdo4+yxizHbxGF0urYy/oJ8+bawdg/FYfv55EdOQItCbVAh5H3EDK6K1Y/kMwGSloptu6zed1ZpnR8k7fnYH8GfHOOmmP9j5i1AfHK9Gezpo76UKdDrjSf2rECpU1CwE1cBAa+BIXrB9T/eg+WNgrVvmzrx0T8j84jthmZ6iw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797371661; c=relaxed/relaxed;
	bh=3YBgAP+ZRAu+6ihCPkk9KpDiY5NgcqvUZlpXHYuwyj8=;
	h=Date:In-Reply-To:Mime-Version:References:Message-ID:Subject:From:
	 To:Cc:Content-Type; b=lZa7sllms+ZdIHdA5sHfw13bS6frsPENfzNguc44zb/6BWNk1Ez69V+tvSV+ckX9pj70CHzhAgFL8NxBF/bFazCSJQPi4bz9j/a7jouDAHZsWW039uxUEbB3QzS40ptjl7RHW70cYHkE1MSOJOMeehLETjKuW2b8TJpX4rtPxJfy8hatUNeu7wnsDC2KwN7dzXiqYRUXU3nxTor5yQXDpm4lyYd0MxYDl0Yty+A6pnzIe1qoJlqNrB75ZyrubpqfcW3yRoOKzv9kQmXX8S8xwow4Zk5Ige2lE5JlHhfjnACs2qFicrx+Dmoj7Fx8sni2qw7IovTwwcxYuWDgm594xw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=google.com; dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=EZoBmu/R; dkim-atps=neutral; spf=pass (client-ip=2001:4860:4864:20::48; helo=mail-oa1-x48.google.com; envelope-from=3blchawgkdfk4d1kc13b7ff7c5.3fdc9elogg3-45mc9jkj.fqc12j.fi7@flex--dmatlack.bounces.google.com; receiver=lists.ozlabs.org) smtp.mailfrom=flex--dmatlack.bounces.google.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=EZoBmu/R;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=flex--dmatlack.bounces.google.com (client-ip=2001:4860:4864:20::48; helo=mail-oa1-x48.google.com; envelope-from=3blchawgkdfk4d1kc13b7ff7c5.3fdc9elogg3-45mc9jkj.fqc12j.fi7@flex--dmatlack.bounces.google.com; receiver=lists.ozlabs.org)
Received: from mail-oa1-x48.google.com (mail-oa1-x48.google.com [IPv6:2001:4860:4864:20::48])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jprRc5Cf5z3cSM
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 16 Dec 2026 08:54:20 +1100 (AEDT)
Received: by mail-oa1-x48.google.com with SMTP id 586e51a60fabf-4a72bcd6599so1090062fac.0
        for <linuxppc-dev@lists.ozlabs.org>; Tue, 15 Dec 2026 13:54:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797371653; x=1797976453; darn=lists.ozlabs.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3YBgAP+ZRAu+6ihCPkk9KpDiY5NgcqvUZlpXHYuwyj8=;
        b=EZoBmu/RbA/KLSlwb/qgIMAxYqxxE2iQTLiBHBUnLLV8HZzJO4JcQO+S4MyMpUyLDU
         mWSoUhjJeRDPXsDKTyYkxc4FF7rKyRGllu/8J4HSv2wPfaM8AQo6rgKNvxHCZTkM45ni
         MCZ2outqTx0Y539BfyjhuVXyevuGyh8/8vB6BnezJ+gJ4557amF00WGgmmUiJhirkAjj
         wyjRtnefl8TiL7bkRT/qumQPV+jkESpdDPi4DH4wIjbrfGFRgxJTud9uwzuHnpaL0S6F
         OGZ12u1FUCvS5OEdpLpkXXrSxnKIboLp90oF+dOU7drnlguR/6idpJkQhyjnhdl74eNQ
         fkHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797371653; x=1797976453;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3YBgAP+ZRAu+6ihCPkk9KpDiY5NgcqvUZlpXHYuwyj8=;
        b=cI38Q5I4SAOqvhlf7ukR2JGnNKb0NRXfuLZBW7xUOgadElQKDc1NIAUKifjy8molGM
         h5mL6ixRdxYYuGZ2d/Di7DM3uV+59Zm2UJ7vOFl0FTw01AvlwFbkyDzLQORlaSBGfv3x
         3VpwpBM7A5jPdLZRPRu5yS0LP0euhyzT2qjRBO31CT36E6uI/Vz3cWlyiyglqNYaCBab
         XqlYYq/Nc9sZtUNb8D+gteu6Oh3x2mjBLz5gDqaMG/YaaaHk+M0hSYN8db1BALnfd0tU
         TxeE24YA+6Jw6k5AyTTIjqls0nf9TLdCS0rE0gkG2Y07yH3uUKDmxqWgqUnylyZqIYfS
         VVKg==
X-Forwarded-Encrypted: i=1; AL+hErF5OmZpHgKLMazm1D22+MjdOreh5nX6s5eE5HwzDN78s71bn9J1HGJ4UgoSN5NppMW+Hl+a3ovq+2AfQkY=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uHW36w10NzaPNxLBkMbfadkUtb2bLUmjAaZ9wCEephUSqlwa1rf
	O5jt1WkXd6DCkBEKmtwk5XP4jeyIQSOsW8lu8pYY3m8JUqc6/48rqm/VcnuxqAmiQnobpe4CULK
	igdhwvsjlj+QEXQ==
X-Received: from ilax3.prod.google.com ([2002:a92:d303:0:b0:552:f0ad:7d64])
 (user=dmatlack job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:81c9:b0:71a:fb4b:a99b with SMTP id 006d021491bc7-71ff0434898mr86984eaf.45.1797371652564;
 Tue, 15 Dec 2026 13:54:12 -0800 (PST)
Date: Tue, 15 Dec 2026 21:53:49 +0000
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
Message-ID: <20261215215406.985352-4-dmatlack@google.com>
Subject: [PATCH v3 03/20] drm/amd/pm: Use pci_saved_config_get_dword() to
 restore config space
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

Read the configuration space header saved by the PCI core with
pci_saved_config_get_dword() in smu_v13_0_6_restore_pci_config(),
instead of reading pci_dev.saved_config_space[] directly.

The PCI core is changing how it stores a device's saved configuration
space, and saved_config_space[] is going away.

No functional change intended.

Signed-off-by: David Matlack <dmatlack@google.com>
---
 drivers/gpu/drm/amd/pm/swsmu/smu13/smu_v13_0_6_ppt.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/amd/pm/swsmu/smu13/smu_v13_0_6_ppt.c b/drivers/gpu/drm/amd/pm/swsmu/smu13/smu_v13_0_6_ppt.c
index 95e288327e45..db133cbde761 100644
--- a/drivers/gpu/drm/amd/pm/swsmu/smu13/smu_v13_0_6_ppt.c
+++ b/drivers/gpu/drm/amd/pm/swsmu/smu13/smu_v13_0_6_ppt.c
@@ -2947,13 +2947,13 @@ static ssize_t smu_v13_0_6_get_gpu_metrics(struct smu_context *smu, void **table
 
 static void smu_v13_0_6_restore_pci_config(struct smu_context *smu)
 {
-	struct amdgpu_device *adev = smu->adev;
+	struct pci_dev *pdev = smu->adev->pdev;
 	int i;
 
 	for (i = 0; i < 16; i++)
-		pci_write_config_dword(adev->pdev, i * 4,
-				       adev->pdev->saved_config_space[i]);
-	pci_restore_msi_state(adev->pdev);
+		pci_write_config_dword(pdev, i * 4,
+				       pci_saved_config_get_dword(pdev, i * 4));
+	pci_restore_msi_state(pdev);
 }
 
 static int smu_v13_0_6_mode2_reset(struct smu_context *smu)
-- 
2.98.0.rc1.299.g237ac43ce3-goog


