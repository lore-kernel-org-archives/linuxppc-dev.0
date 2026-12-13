Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92C95606A330
	for <linuxppc-dev@archiver.kernel.org>; Sun, 13 Dec 2026 15:07:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n6kqzC+A
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jnRWH0qv4z30WF;
	Mon, 14 Dec 2026 02:07:39 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::1329"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797174459;
	cv=none; b=ePDxD/Oe290gc/IPJPJX7aTC5AkjoHSN7QajcKaTV0+9HBqplt0j5ePcLTE2bOt1RSWPOAhgnt9IEvdCuucZfYSzcfH9N0/yCLbAZET1IC+6+rOuMnOKPKmg+QzwCNa+4PGVX2mzRx6PtFsp7YXkxGiYiHSERYckhG8195XGTflqZTLq913BHQXq2ZuZiQ1bwLj9sc6gWjpj+x4buhA/3YVlkqVj+hm4M1Haf64Mon50fnSuSv3ku/RB5Z+Pc6dHpOgchmOXOKjFoG3+RMEonEvYHxnR5mWuKOktCCH3RYVUCFwRbrXh8b8VwZk3qmf5kvOwekoQZscfAJJjxsDXNQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797174459; c=relaxed/relaxed;
	bh=04sgD5YdXBRGg8VtqzFrpU3Py794m6dVAjRErkkPKwk=;
	h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
	 MIME-Version; b=LoN3YM0CmtpjT50AsE28jqoXfXREXCXGzGNrIr90t/pwQqh/j1jWkI7js2ynz3joP4FhofNTWPDox5c5WKsIcbrwgyk9JYMGlNWoII0oGI6qaUnmPb4UFPEDPB4bu5fSjkp2AwLYd+IgO3fzCOXV9VqdETzbRw4fJFAYqN0tCVIHJofRU8mh6IsWQSzGUteLZLes/9ZMY/j7lGGJI+AvzAjmlMZMMlQH7Vs6p3RSpWG3vdsrch0nwHIwjXjXDOxRaoiKj1MPfQkiNdkWq+YMwsr7jkyiCKZp8G5pQ7e1iwNo0Ryc3f9omuakd9w99KGbCslAavOK+xF/Bcx4ZDfMFQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n6kqzC+A; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::1329; helo=mail-dy1-x1329.google.com; envelope-from=ritesh.list@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n6kqzC+A;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::1329; helo=mail-dy1-x1329.google.com; envelope-from=ritesh.list@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-dy1-x1329.google.com (mail-dy1-x1329.google.com [IPv6:2607:f8b0:4864:20::1329])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jnRWG30Ckz30hg
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 14 Dec 2026 02:07:38 +1100 (AEDT)
Received: by mail-dy1-x1329.google.com with SMTP id 5a478bee46e88-3869f03af6aso2776948eec.1
        for <linuxppc-dev@lists.ozlabs.org>; Sun, 13 Dec 2026 07:07:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797174456; x=1797779256; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=04sgD5YdXBRGg8VtqzFrpU3Py794m6dVAjRErkkPKwk=;
        b=n6kqzC+Abzc9RtJlP4DAH3+WjbIeK6YomgslkClfiCUfb9YwW+en7vNQB80ucwmuN7
         11rpJlbX2FpbfrCcjENqdrVq7OO7V31cWyfgm+sQDc/0IlR4zKPouSHHrCcoAL8v7Tl+
         nIwW35BVKZmL7y11URpfMr1Nks5hpFaiS9O/BbLk98YE5rigPZoOdhWdg3SCdo57e1gH
         GDRQEFIHWQQOL29A+MiebprJk7cZ57kJXvb4QitZytB2qNhkZntt0L7WOyhR8Fgu5HUY
         9S5l6hZoYESuw6D+CRqZZb7umwAk1gYz6j+WN8+buPftXsRKBhEmlSLVlrrhUo1Ks12N
         1cIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797174456; x=1797779256;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=04sgD5YdXBRGg8VtqzFrpU3Py794m6dVAjRErkkPKwk=;
        b=fbuCC9GhuRhj6R4sqd95dJKYlX4JQkR3hQzKx0zZkX7tC6zmLZBcZsvMYQ0+A9nRt4
         x9XqPW+BEHRwgxqIUaUF/rTz9tTltXVtQL7tkATNaoEy2tJkZZp0Ft3NgSIrwNPMH4z4
         QgEhD+BzKUXKctFqv06K6108f9q1mvcZhQ+yNz2zfT8HAyvdK6/KHS//EgjuW337PasF
         J1ryrSx0nq18bYJCcr1oHc/BVElv3nbtfYlexjny0IgrRId/EITbjNPWIRvFyK1BVbOl
         aZFm6x3fTMN0W9MnWmH05bcHs43SOkqSx8g59cAMJYPIix7XKGwUttiWJx3GoVsQWRZv
         PYyA==
X-Forwarded-Encrypted: i=1; AL+hErE98clFKjaB7od5QnrZGfWeICeh/JNorfmIjtdGQUJOT0nGt5dGsm9x6F76RP2lPcwS0HPWLKWsFA5IWRQ=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z9US3ohqSS2dHc9ZRJ/q7m+X7cPYn0fQetqqnVVNrMY1d1vKcsk
	/lq4qQ4ilQP9YZ7UtNBwvgW5mhj86F2z6dqcRhDqExbxS6vjDVTTWmRe
X-Gm-Gg: AZFdTZceKG8O/23kDR0USkQqPsz024HHchLfhhdnf3TPb3vxI+ExPmoB47DpNpYPZFX
	YmF1y2/YDobkT2t3ArAuW2MpQhGSYHa0EZOxgPADywvDtheEQIr+lmI48rGTyD5UuxBafTbwjBd
	eel9TE6TOpyKLKQlen3VwHi736YJp1fViiPzWboRx9u2nJZ8X0T7XP9qe2xc3dHujQfiTrey3eZ
	pmw+ErriNxibXuvBNpbEq1Nvc4wgX2TN6/Djqdg+VIfnO8WkECzYSsiMDIvvGNejQ1vJf0wY84R
	+zDFX3JUjUlodjBl8z4clmWbwkukhnB7DuCpy0flY8RYIMhwn8VYhJRI7JvlHkEeVqk4oLqlO4X
	SyAPdVEPAs1iLy4gY9O20TOdVartYOj66hv8prAA+Z+Oij+EG5RGvsWXUobuaM8luv/+M9Z4MBx
	tpuABgUHiLAQrGC8+lAAJ0VEWFr2xqJemlfdqmta8izjcyhq5FNQbKAEGCcm1lL7g5nGVNxVcdh
	Se2wbwZ8PTdzBnPR4n8JuA9cVVccN3VYgMoRPNo8hF5lVj5X5fXDt93ifEaHQMEN3tqXTLWtikw
	fe7JrR4rViOg9pq2uldBtrMIPoAr6iYB+NtEwJyt8xjxPLw/Y9xQWpI=
X-Received: by 2002:a05:7300:26a0:b0:386:a10b:f709 with SMTP id 5a478bee46e88-389f492b499mr4879314eec.21.1797174456180;
        Sun, 13 Dec 2026 07:07:36 -0800 (PST)
Received: from pve-server.rlab ([49.205.216.49])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7702c4asm18536129eec.22.2026.12.13.07.07.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 07:07:35 -0800 (PST)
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
Subject: [PATCH 2/3] dax/bus: fix device name leak in __devm_create_dev_dax() error paths
Date: Sun, 13 Dec 2026 20:37:16 +0530
Message-Id: <e1980fb12d61ed42c35d427384240da068e20f7c.1797170921.git.ritesh.list@gmail.com>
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

__devm_create_dev_dax() calls device_initialize() and dev_set_name()
before it allocates the initial range, the pgmap copy and the dax_device.
When one of those three steps fails, the err_range, err_pgmap and
err_alloc_dax exits free the dev_dax with kfree(). The name that
dev_set_name() allocated belongs to the embedded kobject and is only
freed when the last reference is dropped with put_device(), so it is
leaked.

While at it, let's improve the error handling and route every failure to
err_put, after the device_initialize() is called.

Fixes: c2f3011ee697 ("device-dax: add an allocation interface for device-dax instances")
Signed-off-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
---
 drivers/dax/bus.c | 21 +++++++++------------
 1 file changed, 9 insertions(+), 12 deletions(-)

diff --git a/drivers/dax/bus.c b/drivers/dax/bus.c
index 83442430dc01..7c750665ae74 100644
--- a/drivers/dax/bus.c
+++ b/drivers/dax/bus.c
@@ -1486,11 +1486,12 @@ static struct dev_dax *__devm_create_dev_dax(struct dev_dax_data *data)
 
 	dev = &dev_dax->dev;
 	device_initialize(dev);
+	dev->type = &dev_dax_type;
 	dev_set_name(dev, "dax%d.%d", dax_region->id, dev_dax->id);
 
 	rc = alloc_dev_dax_range(dev_dax, dax_region->res.start, data->size);
 	if (rc)
-		goto err_range;
+		goto err_put;
 
 	if (data->pgmap) {
 		dev_WARN_ONCE(parent, !is_static(dax_region),
@@ -1500,7 +1501,7 @@ static struct dev_dax *__devm_create_dev_dax(struct dev_dax_data *data)
 				sizeof(struct dev_pagemap), GFP_KERNEL);
 		if (!dev_dax->pgmap) {
 			rc = -ENOMEM;
-			goto err_pgmap;
+			goto err_put;
 		}
 	}
 
@@ -1511,7 +1512,7 @@ static struct dev_dax *__devm_create_dev_dax(struct dev_dax_data *data)
 	dax_dev = alloc_dax(dev_dax, NULL);
 	if (IS_ERR(dax_dev)) {
 		rc = PTR_ERR(dax_dev);
-		goto err_alloc_dax;
+		goto err_put;
 	}
 	set_dax_synchronous(dax_dev);
 	set_dax_nocache(dax_dev);
@@ -1531,14 +1532,11 @@ static struct dev_dax *__devm_create_dev_dax(struct dev_dax_data *data)
 	dev->devt = inode->i_rdev;
 	dev->bus = &dax_bus_type;
 	dev->parent = parent;
-	dev->type = &dev_dax_type;
 
 	rc = device_add(dev);
 	if (rc) {
 		kill_dev_dax(dev_dax);
-		free_dev_dax_ranges(dev_dax);
-		put_device(dev);
-		return ERR_PTR(rc);
+		goto err_put;
 	}
 
 	rc = devm_add_action_or_reset(dax_region->dev, unregister_dev_dax, dev);
@@ -1554,12 +1552,11 @@ static struct dev_dax *__devm_create_dev_dax(struct dev_dax_data *data)
 
 	return dev_dax;
 
-err_alloc_dax:
-	kfree(dev_dax->pgmap);
-err_pgmap:
+err_put:
+	/* dev_dax_release() frees the name, the id, the pgmap and dev_dax */
 	free_dev_dax_ranges(dev_dax);
-err_range:
-	free_dev_dax_id(dev_dax);
+	put_device(dev);
+	return ERR_PTR(rc);
 err_id:
 	kfree(dev_dax);
 
-- 
2.39.5


