Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8029D60A2615
	for <linuxppc-dev@archiver.kernel.org>; Tue, 15 Dec 2026 21:54:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lgVHbXeg
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jprRV2zGFz30Vb;
	Wed, 16 Dec 2026 08:54:14 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::c46"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797371654;
	cv=none; b=HipOfZZK2ULAc8agUaRDeer4zcRYCfReYI8vCFvNkBFivzq5ispMsJyI0QeIAb3a1E+AzOxq4dP//AtibMymL/nF+v/MTNUkaNvD0UjQN8aayownnFBCAFADE64wNmJC8b/cqgsBEbWphIxrP/2xAs3NtF1U7/oD0Kg2ovhLw+rTq7ST74mlsHn07rmZAmBZhc1eDg6bebOq6V/hdtbyYt4i6Cpw6pF6mKS9rIaOpWXP1kAu/1vG7KuvIHG6eiZ8eVHIYHkxqpDh8mBslZImRPGrpHSOtUMwV6QlX2a8XikSu3ThEl45rIof1F9Y4qZneX+RgWSL3RxEQPrM2C0jjA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797371654; c=relaxed/relaxed;
	bh=HzB1MlExyyoIIzqB50wBJtT+HkznVWyviqycl5BI1KY=;
	h=Date:In-Reply-To:Mime-Version:References:Message-ID:Subject:From:
	 To:Cc:Content-Type; b=gPPmiPeN5hP+aXb1jN+wrX2OKlLeQOpQoul37p0k0EHnSgXpR8nC1BKio2yN0Ke0bt7bkjZdQbhgmP0lxUAEsDjjIrhNcg5/it1zZGF0EKnWya4Bv3qcalWsUZ2FeKNHwcYu5tVG/eG1h4jW8JIzF4V8oF9i+BAmSgVFzSohyd9f1qst2z6O+w7kZkrRfsbP59rmgMZJw8hXSOGzov9UPCb6VD6DPyjoz30RLV7xjidWWP8CZcLIv9KRUH++CcprPRdmJrpPs5BsfwaVogA1t6ki7LD5B4WypMSYxgSTbYc2+2GKg4+nCr6frDFmSWPsZM0V3kSYpmFwOY2wLRGF2Q==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=google.com; dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lgVHbXeg; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::c46; helo=mail-oo1-xc46.google.com; envelope-from=3archawgkdfc2bziaz195dd5a3.1dba7cjmee1-23ka7hih.doaz0h.dg5@flex--dmatlack.bounces.google.com; receiver=lists.ozlabs.org) smtp.mailfrom=flex--dmatlack.bounces.google.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lgVHbXeg;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=flex--dmatlack.bounces.google.com (client-ip=2607:f8b0:4864:20::c46; helo=mail-oo1-xc46.google.com; envelope-from=3archawgkdfc2bziaz195dd5a3.1dba7cjmee1-23ka7hih.doaz0h.dg5@flex--dmatlack.bounces.google.com; receiver=lists.ozlabs.org)
Received: from mail-oo1-xc46.google.com (mail-oo1-xc46.google.com [IPv6:2607:f8b0:4864:20::c46])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jprRT1lzyz30DY
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 16 Dec 2026 08:54:13 +1100 (AEDT)
Received: by mail-oo1-xc46.google.com with SMTP id 006d021491bc7-71dfd94c032so903859eaf.1
        for <linuxppc-dev@lists.ozlabs.org>; Tue, 15 Dec 2026 13:54:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797371650; x=1797976450; darn=lists.ozlabs.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HzB1MlExyyoIIzqB50wBJtT+HkznVWyviqycl5BI1KY=;
        b=lgVHbXegoB3xvvKvgsdbxMFG9scAyob9eRZsoq3dX610aIx/2sIAhvNF3akJ0Svt+P
         s3FdYR/3X+6gioWz4xDyHlBnnr4KKLVPSclepQvuDaRnPP5YWM4juWtwkQGZSFWt0pyK
         95Qk+gysJ8gPVKN2z2vxZ7SMBuugju4MsCDLhYtX7E0gSHLUq03Uot5SaSFXm/PZQLpa
         +/aIElY8+miP9WYEi90iOkH1Q0mg/2wHwlWV96rLR6zYglBwlD5m6DYe5LXxoK3o+ZVD
         GliA6dwnYkLHS3OCv5h/puoBLXtRLUQi4cniKONaimkQ6KxYXzStXTTs8eIzoFY1Lp7X
         HkTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797371650; x=1797976450;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HzB1MlExyyoIIzqB50wBJtT+HkznVWyviqycl5BI1KY=;
        b=LMw3rwSfAn4aNqqbWYB0w7Bz6PeS1G3YEQLXWeWBdsHf1ZZj1t9nxMji9D1/3fn+vc
         WWdH/VL3JemPRGYtd+4sRXKHdbQWz8CbsIc8bQtCie7XzfxqKrts7fiQZHsN7wzLNr5w
         RRTm6SAZKxMOJ+4P7UPkP65islw6mdTEQHx1AoA4hJRrtl2VMEASB3SWiwnhQxY/IRtA
         AUM4o2bur47Wopff0CB3sDzxCqbuxEsA7IZohq+bz0UJujUJvwEZOvQ/VoHuZ4LD9kb5
         cZv1gV3qFpgjunTwgN+r5Jk9bbq5g0X9O1pbVhQJOICsj+19wY7NqSjwOouQgO+/lOW8
         o6tg==
X-Forwarded-Encrypted: i=1; AL+hErEYVpyvACaFwgdd1gDidUBurbjkOyWvcvF4A9uz7ydfGna5DLjD05VqTDJrVVrQafcFo5Q1WCImFp+bCtk=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uH9OZNi4FCjfgVoqvwUW2cyP2AilHT2hnjnEoQXXzfMO+uzpazG
	bneelzX70XQiq9PtqQnDaT8+B1Q6kUpHyz2d1sIrduS2/ive9+54DrjkRLYxkYxRQTarFRFUvYB
	UhTNkS1ZDCWWkdQ==
X-Received: from ilei19-n2.prod.google.com ([2002:a05:6e02:61d3:20b0:54f:e2c8:e431])
 (user=dmatlack job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:c753:b0:71a:fb34:af74 with SMTP id 006d021491bc7-71ff1f25680mr75221eaf.27.1797371650438;
 Tue, 15 Dec 2026 13:54:10 -0800 (PST)
Date: Tue, 15 Dec 2026 21:53:47 +0000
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
Message-ID: <20261215215406.985352-2-dmatlack@google.com>
Subject: [PATCH v3 01/20] scsi: stex: Don't use pci_dev.saved_config_space as
 a scratch buffer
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
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Save the configuration space header in a local buffer around the
secondary bus reset in stex_hard_reset(), instead of in
pci_dev.saved_config_space.

saved_config_space holds the header that the PCI core saved with
pci_save_state() and restores with pci_restore_state().
stex_hard_reset() only needs somewhere to keep the header while the bus
is reset, but borrowing saved_config_space overwrites the PCI core's
saved copy and ties the driver to a field that the PCI core is about to
replace.

The device sees the same configuration accesses as before.

Signed-off-by: David Matlack <dmatlack@google.com>
---
 drivers/scsi/stex.c | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/drivers/scsi/stex.c b/drivers/scsi/stex.c
index d4899816f7dc..7f14eeab6d18 100644
--- a/drivers/scsi/stex.c
+++ b/drivers/scsi/stex.c
@@ -1306,14 +1306,14 @@ static int stex_abort(struct scsi_cmnd *cmd)
 
 static void stex_hard_reset(struct st_hba *hba)
 {
+	u32 config[PCI_STD_HEADER_SIZEOF / sizeof(u32)];
 	struct pci_bus *bus;
 	int i;
 	u16 pci_cmd;
 	u8 pci_bctl;
 
-	for (i = 0; i < 16; i++)
-		pci_read_config_dword(hba->pdev, i * 4,
-			&hba->pdev->saved_config_space[i]);
+	for (i = 0; i < ARRAY_SIZE(config); i++)
+		pci_read_config_dword(hba->pdev, i * 4, &config[i]);
 
 	/* Reset secondary bus. Our controller(MU/ATU) is the only device on
 	   secondary bus. Consult Intel 80331/3 developer's manual for detail */
@@ -1338,9 +1338,8 @@ static void stex_hard_reset(struct st_hba *hba)
 	}
 
 	ssleep(5);
-	for (i = 0; i < 16; i++)
-		pci_write_config_dword(hba->pdev, i * 4,
-			hba->pdev->saved_config_space[i]);
+	for (i = 0; i < ARRAY_SIZE(config); i++)
+		pci_write_config_dword(hba->pdev, i * 4, config[i]);
 }
 
 static int stex_yos_reset(struct st_hba *hba)
-- 
2.98.0.rc1.299.g237ac43ce3-goog


