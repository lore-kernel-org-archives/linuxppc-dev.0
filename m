Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC74B606A31A
	for <linuxppc-dev@archiver.kernel.org>; Tue, 22 Dec 2026 10:26:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kM7heQJf
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jtrqT2NJ3z3bgh;
	Tue, 22 Dec 2026 21:25:25 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797935125;
	cv=none; b=ivfKnanSlkuC5jqt7nNSy4xyI5kdQ+mrzTXReFepHQcCq96SGjCdk36ku4cP9WlEVMwrsGI1WU+v+eCoxVy0L1aYsOUR2emCouuWpZrPJ8l0lqzLj1tkUhGbDSyGI7MpdEYKKeN7KeWFDQzQsDh/HlrFHAOL/QmjdmifuFukK3KulC7VUZsnpsv6o/G6+I6tqsnaTiihi/b3hHgRk+fC+rlbUSGTtEn+NmPJbmASVU3H+FSx2x8Qetk+zazk7ixdxQG4x/L/2a++anBPqgDA8My7sNUJf8g5dlsv4E27uKBpY+Bolz47T9oGXOO+o1jXMAsQoKxrz8guSicUJ+ucSA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797935125; c=relaxed/relaxed;
	bh=uxyrlNBjNGPHtMeWHsiqLiNfi0WVVjH8kac2edSiBE4=;
	h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
	 MIME-Version; b=AmeyXkJ6BzTyyUpwSgD0SFCcLHtuq9pPLVhS0QF4fIa0N4Ek6NBZV2+ecY/oFf4Ik/N5rq3Kzim7WPMFuaYzSlPDJXipHbnR8VOrycwOn6einoiZULf6fL9gneFE+G3dz46KCJAUye1ZJXDaKYxHQBUPtenwrGk0+byU4tMbudGLpw6tlz3YMSHTDgl21WIucexsYMWHLHmX7SrkAQmVvbTDdDW6oyYk7dO1aAo3zd+eXsBIVMN/457dcVNojWVIIljDrXBd6fMxQaDLAd4htgzMDBkWAjx+Yne29sUqHQjvqMEGOOm2Gopu71Kt6+Vv4eblfUltEqKgK65CKgFAeA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kM7heQJf; dkim-atps=neutral; spf=pass (client-ip=209.85.216.42; helo=mail-pj1-f42.google.com; envelope-from=ritesh.list@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kM7heQJf;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=209.85.216.42; helo=mail-pj1-f42.google.com; envelope-from=ritesh.list@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jtrqS5Ll3z3bV5
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 22 Dec 2026 21:25:24 +1100 (AEDT)
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b5e015ce05so384305a91.0
        for <linuxppc-dev@lists.ozlabs.org>; Tue, 22 Dec 2026 02:25:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797935122; x=1798539922; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uxyrlNBjNGPHtMeWHsiqLiNfi0WVVjH8kac2edSiBE4=;
        b=kM7heQJfui2keJqL0AnCsloBMC7t5kRa0fvrbg90tcFYbWmqzGSFLmS53/4TVT/KQY
         ngzgK6R29IujnXgYEG7BTaaD1ymgpvF6isWKc5WrNYmgPjghg9AKl/W6I/AlkCRHxJ8I
         fV8f/ExfjAh4rTn2gdTeZhougGWPczHUlf/CZDmBzC1ij9K2jinqCthLQtO7fCGey78E
         QxgmbkgKxkwaNEOpevK5ZwTUoVXRy6tSmvJyBSWaAkjE7sR+F7Od04+kQPq3wHV4YaPP
         GKETB31wWUgyljwYahcAOWzsZEaXtxmjnt4J0YtEe8dSzvjjiOdpuv+LL36KWPaOSQ+0
         7eww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797935122; x=1798539922;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uxyrlNBjNGPHtMeWHsiqLiNfi0WVVjH8kac2edSiBE4=;
        b=Eh/XNB6xFiKVQkHZsaG8KVobhoKNC4QcdTvZKS4WKMgX7kgILjHpVwuyUr/sfIK10n
         fphM28kq2r2C+IqTFT0ahXudRecDvqIAYPltvktpWrZpio1OmZDZMq+iHMuR4TVntf+o
         Pt+cd4dzIU1+lFSVea3NP3aZQGIeaUA55G6OYoy/P3E3qeMwYUROU1UYcwldm1M/FKkz
         3lBNPnyKhkFw0Y+zqVuaC/wgRs1ZIz04HkMUiGsuIswV15YaKKHu99ph8E02XS93yDl5
         dd0KiMiUaLAmBnaFKIoTcpLs+juNh4WUnQTyIFXuZpzdyvZT0ognRMeR5tWU/oM+w9Ik
         uwFA==
X-Gm-Message-State: AB4q+uHA1rc2EPoWnsM9Krx157qgmae2/A2eDPRr+kjzxayTApJ2kc3h
	bYbkxen/h+akwuL/p4XsP06Z3QWLFp2m5dv7LwzgauTkvlX8rLYAjv+fuDfh+A==
X-Gm-Gg: AZFdTZdz5E/q+B7W3d82dMvU00etyROzWny2MYzXKSFQDkeZUPAUdew3RGkWsRWNbCm
	QhtV19/JiY0V60216UQanDMFkX6s6h+5eklGWnRVjEJJUuII0UPG3BeY/9Jzr9RNiOGL/HZJyCk
	r0x6rBq4ujL3p4Tk6gEKKzD9yPsxC1/YzW4QGyGYSeMq/QcnvDOyvfXUygUrDAY7MbKExBIbUFg
	GXc2jCsFtcFTJ85eH4hiQU6k76QB5v2FDDnzgrKf1KuC2V5BbCSxSc7SI9FCYmAleswn1yotqt5
	83Zjhg3GPjQwzTzcD3E4i4QeCuFDu8M/f3m8YGPaEbr1amtJassczeIbm2c9/xbXHLYbO15bBYi
	4ZPFHb/iWOsgpLjLHIUkaPSwJ6WKSVN9AovN2xthet/xfTo0GViB5BN4sGVoZZNcQYgxCuio6wb
	3CJZGuZjWXJJm1KEw4/IBc9dZLxxygm8lC/NWn7f/4SsZhNklGTXe8fz/kfRJtSBqbPgoaI0aZa
	4WDqQby+3bwF9T4zs7UFWNkvOv8/xBWNlcf6hLDYhEkmkAbEh4VRt6/FThalRTI+6s5Zb5HDJvD
	9nO3BmffqPyPL6cj0hr1hWhADYvZhjgEcd7M7KEay40gx4objganHjplrakXcKMxs2hx27R+Bpv
	r
X-Received: by 2002:a17:90b:3849:b0:3bb:9967:dda3 with SMTP id 98e67ed59e1d1-3bbbb7dc7f8mr1766925a91.47.1797935121778;
        Tue, 22 Dec 2026 02:25:21 -0800 (PST)
Received: from pve-server.rlab ([49.205.216.49])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7aa48546sm6354912a91.0.2026.12.22.02.25.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 02:25:21 -0800 (PST)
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
Subject: [RFC v2 11/15] pseries/papr_scm: Fix the bounds check in pdsm_cmd_desc()
Date: Tue, 22 Dec 2026 15:53:58 +0530
Message-Id: <c56601029bbc71fb2319ef44e6e1e77bbd0df651.1797933993.git.ritesh.list@gmail.com>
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

pdsm_cmd_desc() should return the descriptor of a PDSM command or
NULL if the command is out of range.

It does not do that today because the range check uses "||" and so
is always true:

	if (cmd >= 0 || cmd < ARRAY_SIZE(__pdsm_cmd_descriptors))
		return &__pdsm_cmd_descriptors[cmd];

The caller i.e. papr_scm_service_pdsm(), does not check for NULL either.
This can't go wrong today, as is_cmd_valid() rejects an out of range
command before papr_scm_service_pdsm() is called.

But let's still fix this by using "&&" and by checking for NULL in the caller.

Fixes: f517f7925b7b ("ndctl/papr_scm,uapi: Add support for PAPR nvdimm specific methods")
Signed-off-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
---
 arch/powerpc/platforms/pseries/papr_scm.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/arch/powerpc/platforms/pseries/papr_scm.c b/arch/powerpc/platforms/pseries/papr_scm.c
index e9895e9b070c..d008dba56708 100644
--- a/arch/powerpc/platforms/pseries/papr_scm.c
+++ b/arch/powerpc/platforms/pseries/papr_scm.c
@@ -931,7 +931,7 @@ static const struct pdsm_cmd_desc __pdsm_cmd_descriptors[] = {
 /* Given a valid pdsm cmd return its command descriptor else return NULL */
 static inline const struct pdsm_cmd_desc *pdsm_cmd_desc(enum papr_pdsm cmd)
 {
-	if (cmd >= 0 || cmd < ARRAY_SIZE(__pdsm_cmd_descriptors))
+	if (cmd >= 0 && cmd < ARRAY_SIZE(__pdsm_cmd_descriptors))
 		return &__pdsm_cmd_descriptors[cmd];

 	return NULL;
@@ -954,6 +954,11 @@ static int papr_scm_service_pdsm(struct papr_scm_priv *p,
 	pdsc = pdsm_cmd_desc(pdsm);

 	/* Validate pdsm descriptor */
+	if (!pdsc) {
+		dev_dbg(&p->pdev->dev, "PDSM[0x%x]: Invalid PDSM\n", pdsm);
+		return -EINVAL;
+	}
+
 	/* Ensure that reserved fields are 0 */
 	if (pdsm_pkg->reserved[0] || pdsm_pkg->reserved[1]) {
 		dev_dbg(&p->pdev->dev, "PDSM[0x%x]: Invalid reserved field\n",
--
2.39.5


