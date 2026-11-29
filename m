Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7966A606A31C
	for <linuxppc-dev@archiver.kernel.org>; Sun, 29 Nov 2026 12:51:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ORVD6bdd
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jcn8W1LRwz2y2T;
	Sun, 29 Nov 2026 23:51:23 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1795956683;
	cv=none; b=OQmDOfjRnaRetjkIyYliDXBwcOeyzX2NT23Kh69WUCJEOyDSXkkq2n/UnxeQUoh8cwdmWgGlWbWWmGEWgfNIl5d918Vk/rVz+EK/p39wvHH5JWJVq4WQZ5QMNregIJN0oN0Po/vqJQHuWWN5EycEg60Dkq2JRSmrv3p3QZEWefjglpXcdWY1k70Lfe7Vg92fq8FfiXO6Qr2WaIK+uePObMEXiHwwlavioYIO0Gf6nS9xrgQcOE8ht0G6tq8DsQ4jwYMCeiSSmswbtB6IeYZS1cSZHy9e3qbvi2avH843eSYYeLMRNkOEf36S7YqHjQcN3N6I3eOVh797T0b2jcAjqw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1795956683; c=relaxed/relaxed;
	bh=voyBqA4T8ex+q2/3FeNUXnP3LgjU8slPqZdUrBmBWxw=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=F7+4hdkDUWhqbBfZBsORy/bobL7dTUred6S4XcCyo+fJlP1C3cxABnb2qfTRz4AnPIp7hQ2ys2iTOxrELuSfjqwgTH2IA0qb0WKR/k0YR5TwHwttcfNSWAZ+MUFRFirE19+++oI9XNHowjWkrDUk8fRSpk/0oRvWpEhltJbv1XTlZm7U05s+rWRc9ZhksXq/zoja1xBTTP6p1QzxbNMquIpICrGehGSgvk2y4nC1uEDgKdZF+wf0X8gXO/u4heOjrWk0qrjEsw50v8ZEIqoK3RMoHiV0wTtxuV44Y3eEbutIYMMfXsrkgjLkr74fTPo5sqEk5hUM6v5pf58HBvvz0Q==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ORVD6bdd; dkim-atps=neutral; spf=pass (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=blum@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ORVD6bdd;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=blum@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jcn8V4HzNz2xLq
	for <linuxppc-dev@lists.ozlabs.org>; Sun, 29 Nov 2026 23:51:22 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 1CE55403A1;
	Sun, 29 Nov 2026 12:51:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 88B031F000C1;
	Sun, 29 Nov 2026 12:51:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795956681;
	bh=voyBqA4T8ex+q2/3FeNUXnP3LgjU8slPqZdUrBmBWxw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ORVD6bddGkr05qUVYQbS5hIIMh0sJUCYmLZV9sKEQT+C40Fo6FffGSz/P/nQHbNbo
	 8Ce1mM76yAXXQskPb27ALOQeBirI4bSOhBWnymPLpOGk64Qj2cXxxmg4WoplLkAzY0
	 yoZTcsKj2qQS49RduB8UYIWB6Y304e00y+fsCKKciVxdKxeUpqbkeikVN73l5TPOb3
	 ztJ7xLH3jQH9aEtYb5DPvKKsnLo4NtEebGXimAko4PdL/M0UM7grYas05wSAkqNZx+
	 AwL6dFreME0loiBhe/LMzzLh667jq9KqmgPEdx/cOei4YCQJsZ35wy3wqFiS+y6Fs/
	 Rj0Yroax6sGkg==
From: Thorsten Blum <blum@kernel.org>
To: Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	Christophe Leroy <chleroy@kernel.org>,
	Ritesh Harjani <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Benjamin Herrenschmidt <benh@kernel.crashing.org>,
	Jean Delvare <khali@linux-fr.org>
Cc: linuxppc-dev@lists.ozlabs.org,
	Thorsten Blum <blum@kernel.org>
Subject: [PATCH 2/3] macintosh/windfarm: Return -ENOMEM on LM87 allocation failure
Date: Sun, 29 Nov 2026 13:50:39 +0100
Message-ID: <20261129125037.1173191-7-blum@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261129125037.1173191-5-blum@kernel.org>
References: <20261129125037.1173191-5-blum@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=758; i=blum@kernel.org; h=from:subject; bh=pPG69bDcwSoXbnxrUAjvRI0NkY6sqpc3RbmEb/1mTdg=; b=kA0DAAoWXqtxINjMdS4ByyZiAGsMH6GjFLaD7iKAaS2OiXJQeOrAD/CjNgSus0xHPbRTz5rqN oh1BAAWCgAdFiEE4Jr4mE11fHmyNFi5XqtxINjMdS4FAmsMH6EACgkQXqtxINjMdS7GuAEAl26t Mwa+kXXTjTK/sH4yBnJV4+f/5wxPXZhkPI7LncsBAPbn/n7gRM3PHOdbCgzto6m0p0SsiQFsYP+ 6pyDbFJYE
X-Developer-Key: i=blum@kernel.org; a=openpgp; fpr=1D60735E8AEF3BE473B69D84733678FD8DFEEAD4
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Return -ENOMEM instead of -ENODEV when kzalloc_obj() fails in
wf_lm87_probe().

Fixes: 08fe5bc75f8c ("powerpc/windfarm: Add lm87 sensor")
Signed-off-by: Thorsten Blum <blum@kernel.org>
---
 drivers/macintosh/windfarm_lm87_sensor.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/macintosh/windfarm_lm87_sensor.c b/drivers/macintosh/windfarm_lm87_sensor.c
index a571035daff6..81dae7b4dbc3 100644
--- a/drivers/macintosh/windfarm_lm87_sensor.c
+++ b/drivers/macintosh/windfarm_lm87_sensor.c
@@ -130,7 +130,7 @@ static int wf_lm87_probe(struct i2c_client *client)
 
 	lm = kzalloc_obj(struct wf_lm87_sensor);
 	if (lm == NULL)
-		return -ENODEV;
+		return -ENOMEM;
 
 	lm->i2c = client;
 	lm->sens.name = name;

