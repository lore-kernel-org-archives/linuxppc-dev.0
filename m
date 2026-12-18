Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE208606A336
	for <linuxppc-dev@archiver.kernel.org>; Fri, 18 Dec 2026 07:16:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=K4AMiJhr
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jrJqK2tzZz2ynW;
	Fri, 18 Dec 2026 18:16:29 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797578189;
	cv=none; b=kawGU8uvQ73zWDbSnRTpVkenQ3Eq4hJzSRINFSCPIfmGK5V+hRgBRu1/F/CoZ5QoQf02kT7h68Ca8wLVm24xn8gun2ruiatDLfpDqLp5FQ1Ml2hmm5o24ykt4bvJspc+1G0mbbb0//wr0YksTEgwAt9mD7DJeG8pwG18WZpBCSvQqIVjzgfJVn9KpeBpU1oB3nLC+DfplnF5yUpjUVl2UxEj+nl8l5+lpq2ZOZwlRgFRVRm5j1/gB00YMbgayn3DojVnqEo/A1LvlMhE8d8E0jx2N3wxG0E0dJKOM8hTW1ia47wOLKslRPfCCiX1MzrVWk+RY4pZNjMwplEtyxKE7A==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797578189; c=relaxed/relaxed;
	bh=K2nw1XB0NLt+oQ4GXOqdyL9aKMZbEEBDHAWWvOzJH4M=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=AaQ8B6QrShCsq7a7fFnywFZwdA371SVYmlm3z0OCPhfXtFI5O6x+bytWpTWbUc6Zz5yYegic7uZ8Yug1kV/gc2bfNdPFL0TPp75/4lthD6NerZPGlG2kB1tzdNmLdi+uKYa7arC+4ymnwHihEHFb4sXSqFliHty2O4ae6VMhyBZBKiTNk2WpeezvCedo3V6Jh2fcGP8E+42f+2C4EszEtmicLEV3ykGtEslg1agQz4g4oPFEHQ5da3oK9W1f0AGVDktzip1aite3+cH7EM2ce+cFQwN0naSBhHXba7GmD8dA0IhRUpgGjWFC5+BG1N7ddKIIuxIbXeuDTMQKuKbDNQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=K4AMiJhr; dkim-atps=neutral; spf=pass (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=shivani@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=K4AMiJhr;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=shivani@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jrJqJ4LX7z2yfR
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 18 Dec 2026 18:16:27 +1100 (AEDT)
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI40N1Y3178896;
	Fri, 18 Dec 2026 07:16:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=pp1; bh=K2nw1XB0NLt+oQ4GXOqdyL9aKMZbEEBDHAWWvOzJH
	4M=; b=K4AMiJhrJZC0Tapbu/LGEnDJ1DJOxOAPrAEeLHuB/gDSZfcbapIse4Cxk
	rsy5XR7vcHDjGusMwa6FvX/0b4MHHh2roeTaXOWODW9HaEZQ5jBL9EIxFTmMuROF
	rD3GqIUhvhyvYltxglr3IAKbQ1fFExlC44F0w/ISpq6fDY7ugS+Olzkds9kb6i1J
	Lk3wLN9avimLRqlBKjO/TJiOWKUCKW+nUUkdOvY8NxCuzpGP1MgI1dT8kMSlBb9C
	8gY3bWST9Wxnm6kF9Xz3mUL++GZ6uvaUzcn9/Xp5UIj6j8P6ZlE9gjxuq5qhN34U
	bhXQkPncLWN0B5w54qpifeQQRM3tg==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgygg6mt7-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 18 Dec 2026 07:16:04 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI3nIFU2484794;
	Fri, 18 Dec 2026 07:16:04 GMT
Received: from smtprelay05.dal12v.mail.ibm.com ([172.16.1.7])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jmhp935jy-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 18 Dec 2026 07:16:04 +0000 (GMT)
Received: from smtpav02.wdc07v.mail.ibm.com (smtpav02.wdc07v.mail.ibm.com [10.39.53.229])
	by smtprelay05.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BI7G2IB27722286
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 18 Dec 2026 07:16:03 GMT
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id CE2D65805B;
	Fri, 18 Dec 2026 07:16:02 +0000 (GMT)
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id B9ABA5805E;
	Fri, 18 Dec 2026 07:15:58 +0000 (GMT)
Received: from li-1f41034c-3387-11b2-a85c-e9b9dc24f310.ibm.com.com (unknown [9.124.208.196])
	by smtpav02.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Fri, 18 Dec 2026 07:15:58 +0000 (GMT)
From: Shivani Nittor <shivani@linux.ibm.com>
To: linuxppc-dev@lists.ozlabs.org
Cc: ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org, eddyz87@gmail.com,
        hbathini@linux.ibm.com, chleroy@kernel.org, maddy@linux.ibm.com,
        bpf@vger.kernel.org
Subject: [PATCH] powerpc32/bpf: Fix undefined shifts in BPF_AND | BPF_K contiguous mask check
Date: Fri, 18 Dec 2026 12:45:56 +0530
Message-ID: <20261218071556.1429273-1-shivani@linux.ibm.com>
X-Mailer: git-send-email 2.55.0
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
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-ORIG-GUID: wUUYav4V_ICQD-kMZqv6LdR5HpTAI1ni
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAyNyBTYWx0ZWRfX8ClPUQAXXIUA
 FA+vpn2QgLeE3AuGtzZNIQsmbliLXiVDqE2/vJFz1brF1W+1Dn4Zc4I+kn0ojiXrVS+CaSvJ5nH
 1uR0mxxKiM4IJjaF+QvbVnEAlN3sA1Q=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAyNyBTYWx0ZWRfX79RhWTPvaEpW
 qTDmRcDHMw1R3wVFEDf9wcRbXm7cQefoqy8tKfXnBmV6DLLemQhUWAOsb71LvJ1CrmxJdbAuSr2
 l78MfL4/Grfzi1/EjPzUyVszxwCFPMja04auPrxkw/HR9rbf6Uwbpe6k1DbFcZWkcuG44N1aM66
 yVUpgP5AixB26Oip7u/8SvxY2kBIuxNh6LI0e7APhC+56OVB4G1ACBgvoqkSeE9nbi8Dsbu/IHB
 +YqqTP/qUcpuN+lfeslEaRIoEX4fPn3S4YjLm5Ll8fElu3Usb0fnFkkLziDaUKkFuR+TKNH43Te
 spcRAOh23K+m4jXwPWy/HxXXCpfAdGy1pTAaz/dPIi6cTI9c4/caiIcOoIOH6seFXjdPM1QY2Pi
 JMUIfh49pOMRdUMc9Ad9NyNaJQdK3xvanADaw1wGve/WxNd/0nD+xJrhyoF9uUlQDxZvvoyxF6k
 HIyJUnlsxLlexG3a8aw==
X-Authority-Analysis: v=2.4 cv=PdVqFShd c=1 sm=1 tr=0 ts=6b24ddb5 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=V8glGbnc2Ofi9Qvn3v5h:22 a=NEAV23lmAAAA:8 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8
 a=tUibu8e2MBMafFDdMecA:9
X-Proofpoint-GUID: Z4rvJIRqQFegGNIPHbnTCJSDfZjoTFZW
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 malwarescore=0 priorityscore=1501 spamscore=0
 lowpriorityscore=0 suspectscore=0 clxscore=1015 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180027
X-Spam-Status: No, score=-22.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When JIT compiling BPF_AND with an immediate whose upper and lower
halfwords are both non-zero, bpf_jit_build_body() checks whether the
immediate is a single contiguous run of set bits, so that a single
rlwinm can be emitted instead of loading the mask into a register:

  imm == (((1 << fls(imm)) - 1) ^ ((1 << (ffs(i) - 1)) - 1))

This expression has two problems:

 - 1 << fls(imm) is a shift by 32 when bit 31 of imm is set, which is
   undefined behaviour for a 32-bit int. This is reported by UBSAN,
   e.g. when OpenSSH's sshd-auth installs its seccomp filter on a
   PowerBook G4:

     UBSAN: shift-out-of-bounds in arch/powerpc/net/bpf_jit_comp32.c:624:27
     shift exponent 32 is too large for 32-bit type 'int'
     bpf_jit_build_body+0x4f28/0x50c4
     bpf_int_jit_compile+0x4c8/0x858
     bpf_prepare_filter+0x588/0x790
     seccomp_set_mode_filter+0x1b8/0xbe0

 - ffs(i) uses the instruction index 'i' instead of the immediate, a
   typo present since the code was introduced. For i == 0 this is a
   shift by -1, which is also undefined. Otherwise, the comparison
   can only succeed if ffs(imm) happens to equal ffs(i), so the
   rlwinm optimisation is mostly missed, but no incorrect code is
   generated.

Replace the open coded mask with GENMASK(), which does not overflow for
bit 31, and use ffs(imm) as intended. imm is never zero here as both
IMM_H(imm) and IMM_L(imm) are non-zero. The rlwinm operands that follow
are unchanged and remain correct for the resulting mask.

This was reported, with the same root cause analysis and the same fix,
by jasongho85 in the linuxppc issue tracker. The fix has been tested
on a PPC32 system under QEMU with CONFIG_UBSAN_SHIFT.

Link: https://github.com/linuxppc/issues/issues/500
Fixes: 51c66ad849a7 ("powerpc/bpf: Implement extended BPF on PPC32")
Cc: stable@vger.kernel.org
Signed-off-by: Shivani Nittor <shivani@linux.ibm.com>
---
 arch/powerpc/net/bpf_jit_comp32.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/powerpc/net/bpf_jit_comp32.c b/arch/powerpc/net/bpf_jit_comp32.c
index f5b9441cf46a..6debc4c5835a 100644
--- a/arch/powerpc/net/bpf_jit_comp32.c
+++ b/arch/powerpc/net/bpf_jit_comp32.c
@@ -621,7 +621,7 @@ int bpf_jit_build_body(struct bpf_prog *fp, u32 *image, u32 *fimage, struct code
 				EMIT(PPC_RAW_ANDI(dst_reg, src2_reg, IMM_L(imm)));
 			} else if (!IMM_L(imm)) {
 				EMIT(PPC_RAW_ANDIS(dst_reg, src2_reg, IMM_H(imm)));
-			} else if (imm == (((1 << fls(imm)) - 1) ^ ((1 << (ffs(i) - 1)) - 1))) {
+			} else if ((u32)imm == GENMASK(fls(imm) - 1, ffs(imm) - 1)) {
 				EMIT(PPC_RAW_RLWINM(dst_reg, src2_reg, 0,
 						    32 - fls(imm), 32 - ffs(imm)));
 			} else {
-- 
2.56.0


