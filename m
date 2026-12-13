Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8465D606A330
	for <linuxppc-dev@archiver.kernel.org>; Sun, 13 Dec 2026 15:07:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tkJo9owN
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jnRWB4dSjz3byl;
	Mon, 14 Dec 2026 02:07:34 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::1333"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797174454;
	cv=none; b=F/tR6kgCVyPiOSplkuI0yQwrgEdjF9Gg5+G5NWDXSnFTLM6LUNSdVYSPqUbuZYHbPbXE+xGysun/+p4QVYwVk76RUC7KEuz0n2UpukmSiKMzeRmjN7JX61U8c9/vDzp9IqL3HzF7O9nA4W/3SGqQuIIncRW1q+LQYHpXOs5RZJ3evBmOPvaXp98hoc6HiZnqkqngU/OC7sfCfpuB+X1ZVdripUsbitMj2pxLS4jHJoGT1GU2mTQaeRIclOWG0N/1Y7knxV4XfIiGelfLU0UpwRT3yhHugUPMeD7CzAnmkJRaBpGbwXCo63Ahf11CP8AeHUJalS8KSZiBoo+cKKkO3w==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797174454; c=relaxed/relaxed;
	bh=Xnz/xYyI+g/oLtgWN7D2jiDa32vvu49KBb7hrej9O04=;
	h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
	 MIME-Version; b=d33D95xrzAhRcS73wxpuZ9sGxbKTZyTVRwpN8n0BB9+YgTQ1bYhwXs94uebzphs4a9Ul8omgQ6pSR5G17VJ4kNwGff9huJCb7MTBGy/9+fyf6w6EH6pvcHMaPT/rsmG+TKgOqkDnNzcpuISHTcEowtfa0WqAFhj5dsheHc1d0S6zKmYC+I/aEQoR8g+k8UQh8iUG0aVATyFQEmOfFMoOUiXLcx/zZJUTR0RFNaUh4aJ4pgA/t+TQmfmeRGDkKU9+178hRjYyeWdbS1RAGKsd0zFB7JGIM2J0dhg2o/6EAGFf/0E+DSYRZ/yGtEAPphBc/5mi/Hlky5u1wHXtAIzU/A==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tkJo9owN; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::1333; helo=mail-dy1-x1333.google.com; envelope-from=ritesh.list@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tkJo9owN;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::1333; helo=mail-dy1-x1333.google.com; envelope-from=ritesh.list@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-dy1-x1333.google.com (mail-dy1-x1333.google.com [IPv6:2607:f8b0:4864:20::1333])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jnRW95TLdz30WF
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 14 Dec 2026 02:07:33 +1100 (AEDT)
Received: by mail-dy1-x1333.google.com with SMTP id 5a478bee46e88-38431138772so3462649eec.1
        for <linuxppc-dev@lists.ozlabs.org>; Sun, 13 Dec 2026 07:07:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797174452; x=1797779252; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Xnz/xYyI+g/oLtgWN7D2jiDa32vvu49KBb7hrej9O04=;
        b=tkJo9owNvw7+NxnwQoredm9jM64n+kkBuoZ0Yholh2Pc4DBZOxxJMNfC+8n0MwrhXk
         Nwt736L61yQQz7d6cSKgvwlZRgHD0BFAXL8iNyRYVQcUPWhuB++/r6Q9zd1OYd6Abr+H
         244XF0zFEPF7r4AQtM9wvHYfrmdt+ZMlfiWfVTe1yK8w8n5UrmRe+vzEO9JDPwVI8Jio
         G+RvlZLAI/4OM2jmWpTR+82HhromEkPlstRuHSLsGoQpS4DyP93/YBASM5025jfM+SWG
         F0BmNt1snPCDr5247zWzlk2Ic7vE/grnY964Wt2hFpQ78b7sNTqDF3yCJkMBU4IpAEcX
         GsaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797174452; x=1797779252;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Xnz/xYyI+g/oLtgWN7D2jiDa32vvu49KBb7hrej9O04=;
        b=NJ+CXWupnhk+Fh6fVh1pxdc7EW0iKxOMh4kh1CdvNR8MtmFHWaobiRYb7mgFBLVw3F
         HBRjH+Jy1f3qPOdzQtSBdqcI+b6tJiIh7b8QbyxUBjXuGLkyAyeLoQsHAGxenKTKBGoX
         KtnrVACuodrehuwtTWfkM7vIawQJM2aRDc5f9sDt3u2oE4BJor8N8EpI77h6/MNFGMjJ
         to6wWjmbMXuABw61B8I3iRcK36KgRToTaZgmCAlZcaEu1tGRWOSBeOSCLDJztHe4K0Zq
         mHLr2DWs24ASt8n7tP8jhO/uh2Q9iHsGr7QwrIGnBrzCNrv3aoFeExncPWaI1GuqrRBu
         rDFQ==
X-Forwarded-Encrypted: i=1; AL+hErFq7SAmaaI75yTZ7m2Yi5FzrCzkjxvoszoVPpUevHj5VqnfsWz+swlXlCyzJ/mjatL8WMyo9yRZMNuGBp4=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uFq7tJaJkFS/AcAF9CZeC/pNxYRr3YSfsosZlOgm6DfWyNBg0H6
	M/zz83A7L5qpF2qQF1JHVU1MQbBTSQErtgFWjkJTIx9DP6ogrReuz7h3
X-Gm-Gg: AZFdTZcsZv3o4OdGb6/1Qd5r0A9kUwS1aIWJBL+JJe30WveNmeceWxA78VZfuHzssq5
	PhDNrSTVlBrA2AdZGJiob10I0Gu6knhJL9Ux3/0MDo26iDNpVLTwns5aRfb1/nIGKxA0mvOuQ3c
	s0s4q/Qyf1+xjmbLVHUSkiTRvph/fXEA/yQzkki6mYhaHfkxxEZqD2W8CWEJOLsGq2nDDMY97Yy
	xCDBWG94aPnZrSUAgXNL3IwA7KKGTT0lR7RtRgG/H3KNS5CSS8HCwa7JC4ytF7kqf4YZUbg3opS
	j1SakDTVIrtWGbc3b75z4MhfphZjiNy/U6Et0JAVtenUghgYLDuNuZ+h7pNBrIS1LM7QKsKN/dk
	ddwE4A3FbGQjFXMX2iIIFth7VmbFed7WT5pwyS5Xr1gJXFTWarnakTvMA/y+48ueGonzDz5o95y
	U9TbjWfhNJizgn6bclr1swWxDdmCbsarsr74KIzJf7J/lDNAxqtxwUXjr80spSW3lnznB7IML/u
	CEiAHd6WI1oWor3W/qltNeIfJ3tWi0S9R/qeu3yFZp8OY5KuEMU+rueiJXEBNsT98N4M63K7EoV
	N5PuRJye61UMB1bARB6m3CMkt4BGoRlU2Q==
X-Received: by 2002:a05:7301:688a:b0:372:32a1:b384 with SMTP id 5a478bee46e88-389f642580bmr6021028eec.33.1797174451666;
        Sun, 13 Dec 2026 07:07:31 -0800 (PST)
Received: from pve-server.rlab ([49.205.216.49])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7702c4asm18536129eec.22.2026.12.13.07.07.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 07:07:31 -0800 (PST)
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
Subject: [PATCH 1/3] dax/bus: Fix dev_dax range leak when device_add fails
Date: Sun, 13 Dec 2026 20:37:15 +0530
Message-Id: <fddbf8459a1a0fe30522b478c008cbebad979624.1797170921.git.ritesh.list@gmail.com>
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

When device_add fails, we never release the ranges which are allocated
by alloc_dev_dax_range(). dev_dax_release() frees the id, the pgmap and
dev_dax, but not the ranges.

So let's explicitly call free_dev_dax_ranges() when device_add() fails.

Fixes: 6268d7da4d19 ("device-dax: Fix range release")
Signed-off-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
---
 drivers/dax/bus.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/dax/bus.c b/drivers/dax/bus.c
index b809e1a264af..83442430dc01 100644
--- a/drivers/dax/bus.c
+++ b/drivers/dax/bus.c
@@ -1536,6 +1536,7 @@ static struct dev_dax *__devm_create_dev_dax(struct dev_dax_data *data)
 	rc = device_add(dev);
 	if (rc) {
 		kill_dev_dax(dev_dax);
+		free_dev_dax_ranges(dev_dax);
 		put_device(dev);
 		return ERR_PTR(rc);
 	}
-- 
2.39.5


