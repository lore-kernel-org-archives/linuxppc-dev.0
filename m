Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2EB7606A330
	for <linuxppc-dev@archiver.kernel.org>; Sun, 13 Dec 2026 15:07:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=koD7JBG9
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jnRWM3TV9z3c3x;
	Mon, 14 Dec 2026 02:07:43 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::132f"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797174463;
	cv=none; b=WGIjx7xvvR1EtGtskzkAac8cPiLeo+FeQB8v+ZAFHRlJEm07IflCrj66P8NRWqOsjA/yHVOR4AMOaj5FoO4MFaf/RG0AdiVNj3QSSGxPcN/r0wByQclRMYBSwAsBuYkoTqHQAP7DH2bUPkqHQDhSzv3YyT58lSyuvxPXayKomn2gBsFFso7WgNBFnb55hNnBKpCWafk+Znf2qgcmcdooE0YaCRP12r/F8WM1pKM7Pir0itR3Ex/nzGXzTmkyQH5NXvgTbbPiMhcAZWOVvLTVE9Ju7oRjD4YoUig/KJUvfvF3nzr9nmEzz+WVgb5nHqoKUiewWS3fZfTPcxwMHq86XA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797174463; c=relaxed/relaxed;
	bh=bgYHz6i58Qef3K+yPFCAy+ZXZcw3kYCd8W/xe7PJv4E=;
	h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
	 MIME-Version; b=oIPr3goLreDNrUjKo4iqqTppShg37JT8EMV9DOhNSLzCwjywLh9w0lGpN9hmoAW7CCECq3zi0LexlrH2ldjyEG3N8awbpOBlp8qCRHegRZ02biI8nxyTUgFLmkXaAEqO5fUPsqg8QoB9zHzK4gjWOuykNxBI7LZ+PshLRHvSPD8J7mVjEkc8Rj+hbbAyRvXeBfjMkb9oppduSXPSSCdTmj15VlSiBPCQlDKqlBVnZz+/PemZ0uwbwgD4oJZBDMB5MW8fSrYUu4rNb7ckiyIFo074zbCGr6YuoeAXRKhejAVqmgQeZ2pwqGd/001EBpCcvfvNq20yFLyuQYL6NOUOVA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=koD7JBG9; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::132f; helo=mail-dy1-x132f.google.com; envelope-from=ritesh.list@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=koD7JBG9;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::132f; helo=mail-dy1-x132f.google.com; envelope-from=ritesh.list@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-dy1-x132f.google.com (mail-dy1-x132f.google.com [IPv6:2607:f8b0:4864:20::132f])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jnRWL5wspz3bW7
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 14 Dec 2026 02:07:42 +1100 (AEDT)
Received: by mail-dy1-x132f.google.com with SMTP id 5a478bee46e88-38747f42472so3851433eec.0
        for <linuxppc-dev@lists.ozlabs.org>; Sun, 13 Dec 2026 07:07:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797174461; x=1797779261; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bgYHz6i58Qef3K+yPFCAy+ZXZcw3kYCd8W/xe7PJv4E=;
        b=koD7JBG9briiCbFp58S62ZwfkhZir6IahwWkIOBd1TYqi4YplLSnBK7rC/XPR6k/qS
         JbAPa4hnkF4hW9DGsg29eFmhfmBJrJO1XnuDBvOLrUWJT9X7JbG4LGlxOHWXbrSb0j7m
         Jm7QzWNQUTKxPzht65P+m/fYHbRO1Is0NARWtJiYSUJptm5jkQCC5A63iBAkW05vbeAG
         5bfOH/FjcCkPXANmq4nBleOOcjM+VjkNhikJjsI0gc8gCT+DFYKGfyl+KsT1a2GoSpwP
         XkfVXnbbeFOYqeHf2KaG4ZxozdisNA0WOEDjWZPXvDAJ+WfXCENscHzBFe31/4JSV7xe
         Lihg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797174461; x=1797779261;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bgYHz6i58Qef3K+yPFCAy+ZXZcw3kYCd8W/xe7PJv4E=;
        b=HKaaJViGOB0SuBQ+QOxXGAkSXtKbgpz9mtYyraFNCMutNLxGbH9RL29RRDJ9wvDonO
         XOYj2wDExyoabzyGhTqEh4SXa1MI2+H6hKoZcstSCzbpIHfxJtft7OE8G0917K60lxwQ
         CYLzzcs7DA6Z66pYoFBb7Aip9Wx/eK47VAS8/EyWYL5bop8fgnNkNYTGwgNl9V7MzZBU
         4UX1yDVIaSY4Iboi9BHWMW5aKCKWybS6NV0tVyNu3juNpjgpv6qfqkcbfwXpLppmlZQE
         5lgaaL+lD3WDL9DyVSdYDbWtqSH9n+umw2SfJJxhQ3jyTOjahYufk9T005vICVkUMddq
         5TsQ==
X-Forwarded-Encrypted: i=1; AL+hErEUuqZb67IrVFGugGHHDXKXVumxKhOUoNV5TYt7pTENwGvPCrvZ4uuBcGeYT3SDq2HUpBUsD+TdOFelZO4=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uECgpfP6u5+9ztnZDl2RqSuxs5o7B1F1UvrpsrDUadbQ6HRcDk4
	8nyHPH/XdYhA+4XIGeLMEh6XVemYUNCPmZ3v250ueBfU+Sgr9QiSftdpnAVwQA==
X-Gm-Gg: AZFdTZenFW7ym11+55rFB+H8oy6bxNLA34ff+PVe1SWaqr84MEtiNr4kGrjAboN3/P2
	Dq3fHsxzJOuINfHbn4EoGdFGGmNvxPSZU7v4SJMFgmgmh19EUXAyQ03izyJ6r8WuipzzcTB4G4F
	RDMfbe+jZJb/kJJznwh+gDiVpbS3lHubGGPIkThnB1kPI4jWwKAfYinH3pZ8Qzphhx5tbEOsA+U
	zxWe9kQEzQpYLz9zwod8y3ZYGARK4Yac+Loh0+1wAG/X2TaYbmHGYL6/61Jqz/hGOe+a/Ek1wa/
	IkXvT1hyLmES6kuwFbvUpw2lyNXceCDj288GVxw/XCyiRk+XLqQVPotuj5smqFPglMWatQCRMLP
	NlkfRqZq7w0SKTNbfIdpiUygzwG12lnyyAxduplTguDLfbVMBOUM8GBwhgeo1F9E2RtiLkTjZRL
	8iBKzth1UluYgMaP0RH0xV9zSABX4c4VWWpqL63Ih6tb5mWP/dLjrXCnx/9OTAXRV0QuiMTYtSD
	cz6LdN9NqXP4oflAE1ZNdEHiv5FqjUJFIW47ItkofDqx8sVGCQuU2Fm8cl1ClZJjmZBjBwd0ylE
	yj/2UHI1y2Ols9g4HGia6OOXCc3KLWvd0Cc=
X-Received: by 2002:a05:7300:2145:b0:388:1c1c:1daa with SMTP id 5a478bee46e88-389fc98da4dmr4930799eec.35.1797174460789;
        Sun, 13 Dec 2026 07:07:40 -0800 (PST)
Received: from pve-server.rlab ([49.205.216.49])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7702c4asm18536129eec.22.2026.12.13.07.07.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 07:07:40 -0800 (PST)
From: "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>
To: nvdimm@lists.linux.dev
Cc: linux-cxl@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Dave Jiang <dave.jiang@intel.com>,
	Alison Schofield <alison.schofield@intel.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Muchun Song <muchun.song@linux.dev>,
	Pavithra Prakash <pavrampu@linux.ibm.com>,
	linuxppc-dev@lists.ozlabs.org,
	linux-mm@kvack.org,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>
Subject: [PATCH 3/3] dax/bus: fix self-deadlock when devm_add_action_or_reset() fails
Date: Sun, 13 Dec 2026 20:37:17 +0530
Message-Id: <2eb7b4c2051bce0d1e97903eee938e013cbdd4b3.1797170921.git.ritesh.list@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <cover.1797170921.git.ritesh.list@gmail.com>
References: <cover.1797170921.git.ritesh.list@gmail.com>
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

__devm_create_dev_dax() runs with dax_region_rwsem held for write and
registers unregister_dev_dax() with devm_add_action_or_reset(). When the
devres allocation fails, devm_add_action_or_reset() calls the action
right away and since commit 6f6544f27e41 ("dax/bus.c: fix locking for
unregister_dax_dev / unregister_dax_mapping paths") unregister_dev_dax()
takes dax_region_rwsem for write unconditionally. The task then waits
for a lock it owns and the bind never returns.

Use devm_add_action() and undo the registration by hand with the lock
held. Basically the same steps as unregister_dev_dax() and the rest like
the ranges and the last reference released by the common error exit.

Fixes: 6f6544f27e41 ("dax/bus.c: fix locking for unregister_dax_dev / unregister_dax_mapping paths")
Signed-off-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
---
 drivers/dax/bus.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/drivers/dax/bus.c b/drivers/dax/bus.c
index 7c750665ae74..be0f2bf23302 100644
--- a/drivers/dax/bus.c
+++ b/drivers/dax/bus.c
@@ -1539,9 +1539,12 @@ static struct dev_dax *__devm_create_dev_dax(struct dev_dax_data *data)
 		goto err_put;
 	}

-	rc = devm_add_action_or_reset(dax_region->dev, unregister_dev_dax, dev);
-	if (rc)
-		return ERR_PTR(rc);
+	rc = devm_add_action(dax_region->dev, unregister_dev_dax, dev);
+	if (rc) {
+		kill_dev_dax(dev_dax);
+		device_del(dev);
+		goto err_put;
+	}

 	/* register mapping device for the initial allocation range */
 	if (dev_dax->nr_range && range_len(&dev_dax->ranges[0].range)) {
--
2.39.5


