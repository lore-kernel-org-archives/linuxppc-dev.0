Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C2D2606A31A
	for <linuxppc-dev@archiver.kernel.org>; Tue, 22 Dec 2026 10:26:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x1Uohudb
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jtrqc1Q2Xz3cRB;
	Tue, 22 Dec 2026 21:25:32 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=209.85.215.175
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797935132;
	cv=none; b=FZpUEDswKLmgR/Q7mBELFjk4u46PpIzgQel5PIOQcfdZd4XGQhkduRms5E70AN9KyAC74LhEAGpdQbBASv4oLAOQUD3Sv2fYEOll7lTwsL60hBsJCNzm+dxs/Upf+UTjU0ZUGLVCEyfgqP8AC4wZXQj/7JMDLsbeh3prF2GAG+0BIzRU6VyjFsf/5SjXTnjsIYt8/oRSr/fjIG7V7gAbZiiB7hrS7x8ZjgfYf8eIFXersHzCE93WksNFVZ59yB2CIBdEnmtG8Jg9qCoLhtYKghIGFx34YIvCFNEs/f+uSF0gYbf/LxG4Q8qf12lJK4Sskc9P5RE5QpYyKmsDO/UF8A==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797935132; c=relaxed/relaxed;
	bh=j/Cxhf59i05YgWVm6SqwLaLGbueLV0mUuVSHyEIqkng=;
	h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
	 MIME-Version; b=WbGY/o+eQD1Bqy+0dlQJY/WZROqRrkXneNvwcERpvprp+9Ox/VeVddvNVc2xdmLH9C1Su0XCxM3fujE0EU0jFju0DUDPA2su+84AVbtbfYEGIo+DbaU8lG6HFW3iBjPD5xn0Fu+wiqEtBMFKL5tDFHbpwPp79uhwxQ/WyBTOgmK0YjdEbmRUPFaUj+FzU0ZiIgYvM6B3rYxR0V1aJwCVfpd4ObFtsozp+oSBRie2/jUnFRvYdJxODpqfDaE+wch1pPT8gaindQfaIa5IUg8LXA3bhFsCDorCQhyWxivKv7OPcV+7IVJ/NdtQgz9Ev1o7/Bo64FleF37IgSGUsa8kxg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x1Uohudb; dkim-atps=neutral; spf=pass (client-ip=209.85.215.175; helo=mail-pg1-f175.google.com; envelope-from=ritesh.list@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x1Uohudb;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=209.85.215.175; helo=mail-pg1-f175.google.com; envelope-from=ritesh.list@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com [209.85.215.175])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jtrqb4JLkz3cR2
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 22 Dec 2026 21:25:31 +1100 (AEDT)
Received: by mail-pg1-f175.google.com with SMTP id 41be03b00d2f7-ce3ef8368d2so410367a12.0
        for <linuxppc-dev@lists.ozlabs.org>; Tue, 22 Dec 2026 02:25:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797935129; x=1798539929; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=j/Cxhf59i05YgWVm6SqwLaLGbueLV0mUuVSHyEIqkng=;
        b=x1UohudbRQxfnyhxqjb/ee8qpH0I9aQctuQ/WJWN2zQ4ToNtushHydM+5TAdTj7lZ7
         yGL3RHBRH3q25afv4Zqo4WoyRF67Tl73FVVTiJQlU7zWgH48T3vSymIRXKhB7zdRcd2Y
         dEW70I56952b63At/yw6G3/2paMY32hFRDcYK3nP7vkmuDKl9d0QwSY7x/DRBTtntqZq
         uCGjXUm9dYopDQtBAkGvjhXWLUphfV1o8IKsoEZKm5doOjGkrN394U7faEEY7gXxXRjH
         7Cs0mgqniwvpVTy7IUjBXHKcA2BqUyBLpp+GmKO2lyND3dVof7IjFSh9FHBr04NXy6HB
         hL3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797935129; x=1798539929;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=j/Cxhf59i05YgWVm6SqwLaLGbueLV0mUuVSHyEIqkng=;
        b=LG0ME4M/wllwAbRWqreGu/pt9uok5xZrsJiu5GiFyTOu4vUb42u9VB71sDLRpX1+rT
         ItNuGQyeF5xZ/1b3bBxPfphN4w2Nqb5mCeLlLjIvqxzzUNn6m2didyP78+Irv+mf8NGJ
         NJ8yZe/O8mUFpjfXZxTYfW47khwH2+YR0JwkMXBCKw7OBIMwowvfXfL5YDQSXSJ1e8jO
         2bJ95bcVBe9XrVp4IH29c0t6oAudfhQkuLh8FqGFMyaSRX8UIPK0pNtmSQ4UEgibBxw7
         ROUA8I4KnEPxgKd3YiXUrSsgOKYGYPQQwKhkC8lrBKiammioJWTUirTfXWzkmxIk8idC
         uPwQ==
X-Gm-Message-State: AB4q+uGeTfmD8y5XXTKgDnGNoY1mn2jsC+lr4DkYGPE0RaquonFf4zaS
	OtymjZQPsVBbAW24skYOEcKuP6JO7OEQmC/jqBdM0hJEeCrKpgOivthpCf3HFg==
X-Gm-Gg: AZFdTZecMRY1iFCiXV8P0LiFqpv+Ba5Ct5Y4sazEGKCmnct9Ks9sD1Mp5DSbhU/qKfu
	cSJBlfEeM1501yEm45TsgbRw5OvpG94I9KS0KGcUvaFL6U6oEUZ0xI3PSfDqztVTdlxh2nFhMlO
	+BIFQvS0eqyirwweGxHUgrB+ZzMygpQtqoxSqh3IV2oVC69qiYfaThtsyQDj5i/dmc86thvZMGh
	wZZasqUTanSj/46kvgb3+yq9kyZZQIy/kq3dg2QYgNFvr1s23IpiVCOvTzodsjxEc1n9u/J4IPh
	a7Tkme684hBJP5Hc0RGzLId2wiIpBKdr+sWrJCeCkkv/AfEk2Tkdu1r06ZaflvRJObbowmZvEav
	J6nM1rcoe4/ILywGEnELohZesc16qr7hgW9/Iu1a/hr8E8eNkZZpIJBRxmPrvZQjQF/J/ORzo6M
	gS/oEFinNXeFxaU1L57l+WALOCmxp/lCp+zPWOQsCiiCF9+ywnzLt/kLH5QRnUGUVISybTSgut0
	OCzv85JKmEYYlAB+xPdah5ugWwrQcRb2dQa0tRhXLJDwG/vKoj5XCIr+YbbsyLzWjDDPS/7awog
	dnL9gs/IoxW2oVjTC7+mIQP06FqHceHjQdO3EfmkrH54BXDE9JSXBro=
X-Received: by 2002:a17:90b:3f87:b0:3bb:8751:43db with SMTP id 98e67ed59e1d1-3bbbaead3bdmr1056691a91.2.1797935128668;
        Tue, 22 Dec 2026 02:25:28 -0800 (PST)
Received: from pve-server.rlab ([49.205.216.49])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7aa48546sm6354912a91.0.2026.12.22.02.25.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 02:25:28 -0800 (PST)
From: "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>
To: linuxppc-dev@lists.ozlabs.org
Cc: Marco Elver <elver@google.com>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Christophe Leroy <chleroy@kernel.org>,
	Venkat Rao Bagalkote <venkat88@linux.ibm.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	linux-kernel@vger.kernel.org,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>
Subject: [RFC v2 13/15] pseries/papr_scm: Read the health bitmap under health_mutex in flags_show()
Date: Tue, 22 Dec 2026 15:54:00 +0530
Message-Id: <64e4f8ae8191f2bffa2009ee30d87ff3d8b91217.1797933993.git.ritesh.list@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <cover.1797933993.git.ritesh.list@gmail.com>
References: <cover.1797933993.git.ritesh.list@gmail.com>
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

flags_show() already calls drc_pmem_query_health(), which refreshes
the cached health bitmap under health_mutex. flags_show() then reads
p->health_bitmap again on its own with READ_ONCE(), after the mutex
is dropped.

Since flags_show() is the only caller of drc_pmem_query_health(), we
may as well let it return the health bitmap which it has read under
the mutex.

This then allows us to drop the WRITE_ONCE() when updating
health_bitmap, since there is no lockless reader remaining for it.

Signed-off-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
---
 arch/powerpc/platforms/pseries/papr_scm.c | 18 +++++++++++-------
 1 file changed, 11 insertions(+), 7 deletions(-)

diff --git a/arch/powerpc/platforms/pseries/papr_scm.c b/arch/powerpc/platforms/pseries/papr_scm.c
index 2a04bf59b853..0bebc7e90081 100644
--- a/arch/powerpc/platforms/pseries/papr_scm.c
+++ b/arch/powerpc/platforms/pseries/papr_scm.c
@@ -521,7 +521,7 @@ static int __drc_pmem_query_health(struct papr_scm_priv *p)
 	if (p->health_bitmap_inject_mask)
 		bitmap = (bitmap & ~p->health_bitmap_inject_mask) |
 			p->health_bitmap_inject_mask;
-	WRITE_ONCE(p->health_bitmap, bitmap);
+	p->health_bitmap = bitmap;
 	dev_dbg(&p->pdev->dev,
 		"Queried dimm health info. Bitmap:0x%016lx Mask:0x%016lx\n",
 		ret[0], ret[1]);
@@ -532,8 +532,11 @@ static int __drc_pmem_query_health(struct papr_scm_priv *p)
 /* Min interval in seconds for assuming stable dimm health */
 #define MIN_HEALTH_QUERY_INTERVAL 60

-/* Query cached health info and if needed call drc_pmem_query_health */
-static int drc_pmem_query_health(struct papr_scm_priv *p)
+/*
+ * Query cached health info and if needed call __drc_pmem_query_health().
+ * On success the health bitmap is returned in @health.
+ */
+static int drc_pmem_query_health(struct papr_scm_priv *p, u64 *health)
 {
 	unsigned long cache_timeout;
 	int rc;
@@ -554,6 +557,9 @@ static int drc_pmem_query_health(struct papr_scm_priv *p)
 		/* Assume cached health data is valid */
 		rc = 0;

+	if (!rc)
+		*health = p->health_bitmap;
+
 	mutex_unlock(&p->health_mutex);
 	return rc;
 }
@@ -1126,13 +1132,11 @@ static ssize_t flags_show(struct device *dev,
 	u64 health;
 	int rc;

-	rc = drc_pmem_query_health(p);
+	/* Get the health bitmap, check masks & update out buffer */
+	rc = drc_pmem_query_health(p, &health);
 	if (rc)
 		return rc;

-	/* Copy health_bitmap locally, check masks & update out buffer */
-	health = READ_ONCE(p->health_bitmap);
-
 	seq_buf_init(&s, buf, PAGE_SIZE);
 	if (health & PAPR_PMEM_UNARMED_MASK)
 		seq_buf_printf(&s, "not_armed ");
--
2.39.5


