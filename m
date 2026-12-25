Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2548606A31A
	for <linuxppc-dev@archiver.kernel.org>; Fri, 25 Dec 2026 02:13:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=caZ92DYR
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jwTmX3g3fz2ySN;
	Fri, 25 Dec 2026 13:13:32 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798164812;
	cv=none; b=gOvAiS3Hc6gudTwc+4HvQ/2hoXtDmA2pzrY67pUz56ExTUyQ2tgLYSlTHNn103mI7v0f1VRhG7gLw/DBgUQ40sNgG500V5vNE3WdqfJ/KlGOESU0s8WspVqhp2Wso4pxPujXo4Tw4Qh0NqaCU9CsQnxHCT3GujGv66pBql9+w1FtQ1crpp7SORIMZTSxUCwnmNh4148FRo8kAUAX/VAd4/XUHZ6pdwyYQBYvbTR4hicy4z6AGq5f61v/gXVgj+htdDaFlsd+K+T8v/NHyOgIFrr9Z2YWX4y4nAbJ0DeqBslH2tNPxrZLFaNvwu6QMewjnpD35tdONoFF5UmiOSQWKw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798164812; c=relaxed/relaxed;
	bh=mmhzP8dx6e2/Y6YxFHGGse5d1+qxvltprKbpg67xL54=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=Vo4P1RagNZch8Dz7BUCznPzWYuSDteqk7K/T46c4l5gkVsdMtGdnIjaFK8WxgHuutEAzF2hxECvbXf8ZIQMoLCz964ilITO8QGb9n5bdWovzwxaNY3lG5aTALcFTTCCxMIEFdrG5wAtFje5toiv3SrQqapRCpA1sZuPDCQ0cgL4qsDFlXv8pLRTzYN/JfNCSQqLNI7Fijtu7VZD3BgQlMBhFRsnwxjFl1M9LfcLGrcR1EwAXakEC960MUXhMqTzISAmOuYlcWn+nfjNYGk9DkXN75X3r2U1x4o6U1EZM2X5Z9gS5epY/uNB8KfiLHSTRfsICRO/4EbZgnYlu2zOjXA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=caZ92DYR; dkim-atps=neutral; spf=pass (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=tatashin@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=caZ92DYR;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=tatashin@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jwTmW3wvGz2ySH
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 25 Dec 2026 13:13:31 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 630B8609DC;
	Fri, 25 Dec 2026 02:13:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 675B31F000D9;
	Fri, 25 Dec 2026 02:13:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798164808;
	bh=mmhzP8dx6e2/Y6YxFHGGse5d1+qxvltprKbpg67xL54=;
	h=From:To:Cc:Subject:Date;
	b=caZ92DYR0zsX2/TFv561Qo5TVjrGWbd25WcX67BplhGKhgiD/LRzhC8rrVDFghffH
	 UFW7JKsYlOuAuI30s12CGVHaqzaENIM408gI8vdt43yT/P+pARoKZrHx+msfUyytpZ
	 DtmSAQISi43W9Eh6ojwyXobl+wMJm/96xXNqh44jMy5yWupcd/tlkcNOpkZIjchnNg
	 PRlCkGoodMYXXDFoK7frDDzJNrrn/NSbhfh8/+N0NoQtFMT945FRYuddP8jSubiiEv
	 FJbQH9gMli+FESuN7lDCq8f45p72Je66L1CHso1+ywkCLOKk/nHkF+ZHkUHmVelb4S
	 6tVAtVItO1QmA==
From: Pasha Tatashin <tatashin@kernel.org>
To: maddy@linux.ibm.com
Cc: akpm@linux-foundation.org,
	andrew+kernel@donnellan.id.au,
	chleroy@kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	mpe@ellerman.id.au,
	npiggin@gmail.com,
	ritesh.list@gmail.com,
	rmclure@linux.ibm.com,
	sshegde@linux.ibm.com,
	tatashin@kernel.org
Subject: [PATCH] powerpc/64s: use pte_hw_valid() in pte_user_accessible_page()
Date: Thu, 24 Dec 2026 21:13:25 -0500
Message-ID: <20261225021325.1431808-1-tatashin@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

With CONFIG_PAGE_TABLE_CHECK enabled on Book3S 64, operations that
invalidate a huge table entry and then install a replacement (such as
mprotect(), NUMA balancing, MADV_FREE, or THP migration) trigger a
BUG_ON() map-count underflow in page_table_check_clear().

Invalidating the entry clears _PAGE_PRESENT, marks it _PAGE_INVALID, and
drops its page table check map count. The subsequent set_p*d_at() clears
whatever is already in the slot before installing the new entry. Because
pte_user_accessible_page() tests pte_present(), which stays true for
_PAGE_INVALID entries, the same mapping is dropped a second time and the
count goes negative.

Check pte_hw_valid() instead of pte_present(), matching x86 and arm64.
Invalidated entries are then ignored on the replacement store, while
PROT_NONE mappings still have _PAGE_PRESENT set on Book3S 64 and remain
accounted.

Fixes: 2f5e576598c9 ("powerpc/mm: implement *_user_accessible_page() for ptes")
Cc: stable@vger.kernel.org
Reported-by: Piotr Kubaj <pkubaj@anongoth.pl>
Closes: https://lore.kernel.org/20261224225739.20226@anongoth.pl
Suggested-by: Piotr Kubaj <pkubaj@anongoth.pl>
Signed-off-by: Pasha Tatashin <tatashin@kernel.org>
---
 arch/powerpc/include/asm/book3s/64/pgtable.h | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/arch/powerpc/include/asm/book3s/64/pgtable.h b/arch/powerpc/include/asm/book3s/64/pgtable.h
index dff8790a047d..b8dad5b56d1a 100644
--- a/arch/powerpc/include/asm/book3s/64/pgtable.h
+++ b/arch/powerpc/include/asm/book3s/64/pgtable.h
@@ -551,7 +551,13 @@ static inline bool pte_access_permitted(pte_t pte, bool write)
 
 static inline bool pte_user_accessible_page(struct mm_struct *mm, unsigned long addr, pte_t pte)
 {
-	return pte_present(pte) && pte_user(pte);
+	/*
+	 * Entries temporarily invalidated with _PAGE_INVALID (such as by
+	 * pmdp_invalidate() or pudp_invalidate()) still satisfy pte_present(),
+	 * even though _PAGE_PRESENT is clear and page_table_check has already
+	 * cleared them. Test pte_hw_valid() so they are not counted again.
+	 */
+	return pte_hw_valid(pte) && pte_user(pte);
 }
 
 /*
-- 
2.98.0.rc2.307.g244b56dba8-goog


