Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FEE2606A322
	for <linuxppc-dev@archiver.kernel.org>; Wed,  2 Dec 2026 09:19:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Op6Mdujo
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jfXJ76Mwlz2xQK;
	Wed, 02 Dec 2026 20:19:03 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796203143;
	cv=none; b=fbabz0ONyXghpbLF2VNfQpHAloTJdnfP6gvBu89vKnz2ulxYtDcFcggxtopQjPCFed0RKlRXu1xdmf4FcC0O5g8+RxW8exPlvtidInDQ3AkRPFzEmR1Vb6D4kWnPdq456vSV47Y+RpX7rRzmzACqen6Jrv0TLN9/gEhyBQ99jAu1GRJn/7hAI9neryznSL2f3gsid5DYQO8Q+6bSpzTRBgefg5vmecBt40vLYcyQNGzyG860wYcxGxyCyGVRhL8RQcreP4whrHdqDujc30UEwUF20TWFr7T93XFPB7360CzbwOApWq2EUfbBo29DdUhliFX/rvnUYKPPuW+K9vIwvA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796203143; c=relaxed/relaxed;
	bh=QjdLkpjYdDP+9muH9CVXRE385rYTD2lG5ItsIgnmch4=;
	h=From:To:Cc:Subject:Date:Message-Id:MIME-Version; b=Rr8M4zNZNEO87ihpzhsHg66SaT0zE9kNSl0rA1Qv3RB0S3MYe4aJ+6g/2Mz+5LSOKUvQb+VTt0tVKAbertNVjfzoIYxrAkMW6odMHf4WsdpWj7B0JMsfew4so+yUJ9WPuHne/sJwWUBf2ssyuJ62qCNLk6bISzYmMScnbaiQaLtPCmeld6YZ/xxEGHXZW6+jK5DUty37AhQTP1M8bjyualGf98zuZHXYlpTebvbvCryG5AYGrKe4/CbPnSZnjEngy3d+Qds1+281M2o/l1+geRKi+fNQz6yP+7RwUEQqBmTDaufkkEhr0mRl/AOOFkdzUerVoae5dDzpLGcXtyq+8A==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=163.com; dkim=pass (1024-bit key; unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Op6Mdujo; dkim-atps=neutral; spf=pass (client-ip=220.197.31.2; helo=m16.mail.163.com; envelope-from=haoxiang_li2024@163.com; receiver=lists.ozlabs.org) smtp.mailfrom=163.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Op6Mdujo;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=163.com (client-ip=220.197.31.2; helo=m16.mail.163.com; envelope-from=haoxiang_li2024@163.com; receiver=lists.ozlabs.org)
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jfXJ36JMMz2xPb
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 02 Dec 2026 20:18:57 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=Qj
	dLkpjYdDP+9muH9CVXRE385rYTD2lG5ItsIgnmch4=; b=Op6MdujovbTE2wrjtI
	pgaK58wSAQSu8aaAHYJ9FAhi8FYJYPlOgz9iYABtSvVRAWqC4zMVQO4GQUxDRSZ6
	n2I0Ll2QJk8RiBegvFP2KXPT8WrElq0KVT1Elt+5do9GcUo3XPednvmEYMKkgSkb
	STqabuQ4jdL7QphAdSgoSFY5w=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-2 (Coremail) with SMTP id _____wCHjyQP4g9rxOGALw--.57686S2;
	Wed, 02 Dec 2026 17:17:05 +0800 (CST)
From: Haoxiang Li <haoxiang_li2024@163.com>
To: maddy@linux.ibm.com,
	npiggin@gmail.com,
	mpe@ellerman.id.au,
	chleroy@kernel.org,
	ritesh.list@gmail.com,
	sshegde@linux.ibm.com,
	hollisb@us.ibm.com,
	avi@redhat.com,
	yu.liu@freescale.com
Cc: kvm@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	Haoxiang Li <haoxiang_li2024@163.com>
Subject: [PATCH] KVM: PPC: Fix a memory leak in kvmppc_e500_init()
Date: Wed,  2 Dec 2026 17:17:01 +0800
Message-Id: <20261202091701.9062-1-haoxiang_li2024@163.com>
X-Mailer: git-send-email 2.25.1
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
X-CM-TRANSID:_____wCHjyQP4g9rxOGALw--.57686S2
X-Coremail-Antispam: 1Uf129KBjvdXoWrKr47Ar4rJw1kGrW3Zw1DZFb_yoWfuFc_u3
	ZFy3WIgr1rAa1Duwn0yw4DKF1UG3ykJF1Fkrs0q3sxt3s8X3ZxArZrXwnxuw10qrZ8AFsr
	GFW8G3W3Ja4IyjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7sRMpnQUUUUUU==
X-CM-SenderInfo: xkdr5xpdqjszblsqjki6rwjhhfrp/xtbC7RFbyWsP4hHQRgAA3v
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

kvmppc_booke_init() allocates pages for the Book E exception
handlers. If the kvm_init() call fails, kvmppc_e500_init()
returns without freeing those pages. Free the pages on this
error path.

Fixes: bc8080cbcc88 ("KVM: ppc: E500 core-specific code")
Signed-off-by: Haoxiang Li <haoxiang_li2024@163.com>
---
 arch/powerpc/kvm/e500.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/arch/powerpc/kvm/e500.c b/arch/powerpc/kvm/e500.c
index c58a5a5fb64c..3df53e55765c 100644
--- a/arch/powerpc/kvm/e500.c
+++ b/arch/powerpc/kvm/e500.c
@@ -532,8 +532,11 @@ static int __init kvmppc_e500_init(void)
 			   ivor[max_ivor] + handler_len);
 
 	r = kvm_init(sizeof(struct kvmppc_vcpu_e500), 0, THIS_MODULE);
-	if (r)
+	if (r) {
+		free_pages(kvmppc_booke_handlers, VCPU_SIZE_ORDER);
 		goto err_out;
+	}
+
 	kvm_ops_e500.owner = THIS_MODULE;
 	kvmppc_pr_ops = &kvm_ops_e500;
 
-- 
2.25.1


